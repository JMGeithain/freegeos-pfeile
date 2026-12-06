##############################################################################
#
#  PROJEKT:   Pfeile für FreeGEOS
#  DATEI:     pfeile.gp - Geode-Parameter für den GLUE-Linker
#
##############################################################################

name     pfeile.app
longname "Pfeile"

# Eigene Anwendungskennung; Tokenchars muessen eindeutig sein.
tokenchars "PFLE"
tokenid    16506

type   appl, process, single
class  PfeileProcessClass
appobj PfeileApp

heapspace 4000
stack     2000

library geos
library ui
library ansic

resource AppResource  ui-object
resource Interface    ui-object
resource Content      object

export PfeileContentClass
export PfeilePageClass
