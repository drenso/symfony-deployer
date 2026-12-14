<?php

declare(strict_types=1);

use Rector\Config\RectorConfig;

return RectorConfig::configure()
  ->withPaths(['./src'])
  ->withImportNames()
  ->withPhpSets()
  ->withPreparedSets(
    typeDeclarations: true,
  )
  ->withSkip([
    Rector\Php55\Rector\String_\StringClassNameToClassConstantRector::class => [
      'config/**',
    ],
  ]);
