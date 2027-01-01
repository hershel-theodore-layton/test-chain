#!/usr/bin/env hhvm
/** test-chain is MIT licensed, see /LICENSE. */
namespace HTL\TestChain\_Private;

use namespace HH;
use namespace HH\Lib\{C, Vec};
use function file_exists, getcwd;
use const PHP_EOL;

<<__EntryPoint>>
async function bin_async()[defaults]: Awaitable<void> {
  $argv =
    HH\global_get('argv') as Container<_> |> Vec\map($$, $x ==> $x as string);

  $cwd = getcwd() as string;
  $hhconfig = $cwd.'/.hhconfig';

  if (
    !file_exists($hhconfig) && !C\contains($argv, '--skip-working-dir-check')
  ) {
    echo 'This script is intended to be run at the root of your repository,'.
      ' but the hhconfig file '.
      $hhconfig.
      ' does not exist. Please run this script from the root of your repository'.
      ' or pass the --skip-working-dir-check flag to bypass this message.'.
      PHP_EOL;
    exit(1);
  }

  await Cli::goAsync($cwd, $argv);
}
