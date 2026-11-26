#!/bin/bash

IcmBriefDescription="Build And Install Emacs Based On The Official source distribution (git and tar)"

ORIGIN="
* Revision And Libre-Halaal CopyLeft -- Part Of ByStar -- Best Used With Blee
"

####+BEGIN: bx:bash:top-of-file :vc "cvs" partof: "bystar" :copyleft "halaal+brief"
typeset RcsId="$Id: lcaEmacsSrcBinsPrep.sh,v 1.11 2020-05-18 02:47:44 lsipusr Exp $"
# *CopyLeft*
# Copyright (c) 2011 Neda Communications, Inc. -- http://www.neda.com
# See PLPC-120001 for restrictions.
# This is a Halaal Poly-Existential intended to remain perpetually Halaal.
####+END:

__author__="
* Authors: Mohsen BANAN, http://mohsen.banan.1.byname.net/contact
"


####+BEGIN: bx:bsip:bash:seed-spec :types "seedActions.bash"
SEED="
*  /[dblock]/ /Seed/ :: [[file:/bisos/core/bsip/bin/seedActions.bash]] | 
"
FILE="
*  /This File/ :: /bisos/core/bsip/bin/lcaEmacsSrcBinsPrep.sh 
"
if [ "${loadFiles}" == "" ] ; then
    /bisos/core/bsip/bin/seedActions.bash -l $0 "$@" 
    exit $?
fi
####+END:

_CommentBegin_
####+BEGIN: bx:dblock:global:file-insert-cond :cond "./blee.el" :file "/bisos/apps/defaults/software/plusOrg/dblock/inserts/topControls.org"
*      ================
*  /Controls/ ::  [[elisp:(org-cycle)][| ]]  [[elisp:(show-all)][Show-All]]  [[elisp:(org-shifttab)][Overview]]  [[elisp:(progn (org-shifttab) (org-content))][Content]] | [[file:Panel.org][Panel]] | [[elisp:(blee:ppmm:org-mode-toggle)][Nat]] | [[elisp:(bx:org:run-me)][Run]] | [[elisp:(bx:org:run-me-eml)][RunEml]] | [[elisp:(delete-other-windows)][(1)]] | [[elisp:(progn (save-buffer) (kill-buffer))][S&Q]]  [[elisp:(save-buffer)][Save]]  [[elisp:(kill-buffer)][Quit]] [[elisp:(org-cycle)][| ]]
** /Version Control/ ::  [[elisp:(call-interactively (quote cvs-update))][cvs-update]]  [[elisp:(vc-update)][vc-update]] | [[elisp:(bx:org:agenda:this-file-otherWin)][Agenda-List]]  [[elisp:(bx:org:todo:this-file-otherWin)][ToDo-List]] 
####+END:
_CommentEnd_

_CommentBegin_
*      ================
*  [[elisp:(beginning-of-buffer)][Top]] ################ [[elisp:(delete-other-windows)][(1)]] CONTENTS-LIST ################
_CommentEnd_

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || TODOs     ::  Status, Notes, Todos    [[elisp:(org-cycle)][| ]]
_CommentEnd_

_CommentBegin_


** TODO [#A] Capture as template and include in begin and start. etc.
   SCHEDULED: <2019-07-25 Thu>
_CommentEnd_



_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || IIC       ::  vis_moduleDescription    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_moduleDescription {  cat  << _EOF_
*  [[elisp:(org-cycle)][| ]]  Xrefs         :: *[Related/Xrefs:]*  <<Xref-Here->>  -- External Documents  [[elisp:(org-cycle)][| ]]
**  [[elisp:(org-cycle)][| ]]  Panel        :: [[file:/libre/ByStar/InitialTemplates/activeDocs/blee/lcntPublications/lcntModel/fullUsagePanel-en.org::seedLcntProc.sh][Panel Roadmap Documentation]] [[elisp:(org-cycle)][| ]]
*  [[elisp:(org-cycle)][| ]]  Info          :: *[Module Description:]* [[elisp:(org-cycle)][| ]]
This is to be kept in sync with debEmacsSrcBuild pipx package.
_EOF_
}

_CommentBegin_
*  [[elisp:(beginning-of-buffer)][Top]] ################ [[elisp:(delete-other-windows)][(1)]]  *Seed Extensions*
_CommentEnd_

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Imports   ::  Prefaces (Imports/Libraries)    [[elisp:(org-cycle)][| ]]
_CommentEnd_

. ${opBinBase}/opAcctLib.sh
. ${opBinBase}/opDoAtAsLib.sh
. ${opBinBase}/lpParams.libSh
. ${opBinBase}/lpReRunAs.libSh

. ${opBinBase}/lpInBaseDirDo.libSh

. ${opBinBase}/distHook.libSh

# PRE parameters

baseDir=""

srcObtainForm="git"

#
# BEGIN PKG Base Variables

#emacsVerLatest="emacs29"
#emacsVerLatest="emacs30"
emacsVerLatest="emacs31"
emacsVerCurrent="emacs28"

srcPkgName="${emacsVerCurrent}"

srcBuildScript=""
srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}-tar"

distEmacsTarFile=${srcPkgName}.tar
distEmacsTarUrl="http://ftp.gnu.org/pub/gnu/emacs/${distEmacsTarFile}.gz"

prepCmndLine=""

srcObtainBaseDir=""  # NOTYET
buildConfigOptions=""

#
#
# END PKG Base Variables
#

function G_postParamHook {
     return 0
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]   *Examples*      :: /ICM Examples/ [[elisp:(org-cycle)][| ]]
_CommentEnd_

_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  [[elisp:(blee:ppmm:org-mode-toggle)][Nat]] [[elisp:(beginning-of-buffer)][Top]] [[elisp:(delete-other-windows)][(1)]] || IIF       ::  vis_examples    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_examples {
    typeset extraInfo="-h -v -n showRun"
    #typeset extraInfo=""
    typeset runInfo="-p ri=lsipusr:passive"

    typeset examplesInfo="${extraInfo} ${runInfo}"

    visLibExamplesOutput ${G_myName} 
  cat  << _EOF_
$( examplesSeperatorTopLabel "${G_myName}" )
$( examplesSeperatorChapter "Full Service" )
${G_myName} ${extraInfo} -i srcFullBuild
$( examplesSeperatorChapter "Build In Steps With srcPkgSelector" )
srcPkgSelector is one of: latest current emacsNext emacs31 emacs30 emacs29 emacs28 emacs27 emacs26
  emacsNext = emacs MASTER, bleeding edge, for testing latest features. Moves; NOT reproducible.
  emacsNN   = RELEASED tag by default (eg emacs31 -> emacs-31.1). Add "branch" for the daily tip.
  latest    = ${emacsVerLatest} -- deliberately a RELEASED version, never emacsNext.
srcObtainForm is one of: git (default, RELEASED tag) | branch (DAILY branch tip) | tar (historic)
$( examplesSeperatorSection "srcPkgSpecPrep:: determine driving params for specified emacs version" )
${G_myName} ${extraInfo} -i srcPkgSpecPrep # defaults to latest
${G_myName} ${extraInfo} -i srcPkgSpecPrep current
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacsNext              # BLEEDING EDGE -- master, for testing latest
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs31                # RELEASED -- tag emacs-31.1
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs31 branch         # DAILY -- tip of emacs-31, moving
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs30                # RELEASED -- tag emacs-30.2
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs30 branch         # DAILY -- tip of emacs-30, moving
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs29
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs28
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs27
${G_myName} ${extraInfo} -i srcPkgSpecPrep emacs26 tar
$( examplesSeperatorSection "srcEnvSetup:: Setup (apt install) Needed Packages For Buidling" )
${G_myName} ${extraInfo} -i srcEnvSetup # defaults to latest
${G_myName} ${extraInfo} -i srcEnvSetup current
${G_myName} ${extraInfo} -i srcEnvSetup emacsNext
${G_myName} ${extraInfo} -i srcEnvSetup emacs31
${G_myName} ${extraInfo} -i srcEnvSetup emacs30
${G_myName} ${extraInfo} -i srcEnvSetup emacs29
${G_myName} ${extraInfo} -i srcEnvSetup emacs28
${G_myName} ${extraInfo} -i srcEnvSetup emacs27
${G_myName} ${extraInfo} -i srcEnvSetup emacs26
$( examplesSeperatorSection "srcPkgObtain:: git clone or wget file.tar -- Get The Sources" )
${G_myName} ${extraInfo} -i srcPkgObtain # defaults to latest
${G_myName} ${extraInfo} -i srcPkgObtain current
${G_myName} ${extraInfo} -i srcPkgObtain emacsNext
${G_myName} ${extraInfo} -i srcPkgObtain emacs31
${G_myName} ${extraInfo} -i srcPkgObtain emacs30
${G_myName} ${extraInfo} -i srcPkgObtain emacs29
${G_myName} ${extraInfo} -i srcPkgObtain emacs28
${G_myName} ${extraInfo} -i srcPkgObtain emacs27
${G_myName} ${extraInfo} -i srcPkgObtain emacs26
$( examplesSeperatorSection "srcBuild:: make config; make bootstrap -- Build With Sources" )
${G_myName} ${extraInfo} -i srcBuild # defaults to latest
${G_myName} ${extraInfo} -i srcBuild current
${G_myName} ${extraInfo} -i srcBuild emacsNext
${G_myName} ${extraInfo} -i srcBuild emacs31
${G_myName} ${extraInfo} -i srcBuild emacs30
${G_myName} ${extraInfo} -i srcBuild emacs29
${G_myName} ${extraInfo} -i srcBuild emacs28
${G_myName} ${extraInfo} -i srcBuild emacs27
${G_myName} ${extraInfo} -i srcBuild emacs26
$( examplesSeperatorChapter "srcBinInstall:: sudo make install -- Install Build Results" )
${G_myName} ${extraInfo} -i srcBinInstall # defaults to latest
${G_myName} ${extraInfo} -i srcBinInstall current
${G_myName} ${extraInfo} -i srcBinInstall emacsNext
${G_myName} ${extraInfo} -i srcBinInstall emacs31
${G_myName} ${extraInfo} -i srcBinInstall emacs30
${G_myName} ${extraInfo} -i srcBinInstall emacs29
${G_myName} ${extraInfo} -i srcBinInstall emacs28
${G_myName} ${extraInfo} -i srcBinInstall emacs27
${G_myName} ${extraInfo} -i srcBinInstall emacs26
$( examplesSeperatorChapter "postInstall:: " )
${G_myName} ${extraInfo} -i postInstall # defaults to latest
${G_myName} ${extraInfo} -i postInstall current
${G_myName} ${extraInfo} -i postInstall emacsNext
${G_myName} ${extraInfo} -i postInstall emacs31
${G_myName} ${extraInfo} -i postInstall emacs30
${G_myName} ${extraInfo} -i postInstall emacs29
${G_myName} ${extraInfo} -i postInstall emacs28
${G_myName} ${extraInfo} -i postInstall emacs27
${G_myName} ${extraInfo} -i postInstall emacs26
$( examplesSeperatorChapter "srcFullBuild:: srcEnvSetup + obtain + build + install -- Full Service" )
$( examplesSeperatorChapter "srcFullBuild:: when rebuilding is desired specify -f (forceMode) " )
${G_myName} ${extraInfo} -i srcFullBuild # defaults to latest
${G_myName} ${extraInfo} -i srcFullBuild current
${G_myName} ${extraInfo} -i srcFullBuild emacsNext
${G_myName} ${extraInfo} -i srcFullBuild emacs31
${G_myName} ${extraInfo} -i srcFullBuild emacs30
${G_myName} ${extraInfo} -i srcFullBuild emacs29
${G_myName} ${extraInfo} -i srcFullBuild emacs28
${G_myName} ${extraInfo} -i srcFullBuild emacs27
${G_myName} ${extraInfo} -i srcFullBuild emacs26
$( examplesSeperatorChapter "Installation Verification:: Is Specified Emacs Installed?" )
${G_myName} ${extraInfo} -i installedVerify # defaults to latest
${G_myName} ${extraInfo} -i installedVerify current
${G_myName} ${extraInfo} -i installedVerify emacsNext
${G_myName} ${extraInfo} -i installedVerify emacs31
${G_myName} ${extraInfo} -i installedVerify emacs30
${G_myName} ${extraInfo} -i installedVerify emacs29
${G_myName} ${extraInfo} -i installedVerify emacs28
${G_myName} ${extraInfo} -i installedVerify emacs27
${G_myName} ${extraInfo} -i installedVerify emacs26
$( examplesSeperatorChapter "Set as default:: /usr/local/bin/{emacs,emacsclient}" )
${G_myName} ${extraInfo} -i setAsDefault  # defaults to latest
${G_myName} ${extraInfo} -i setAsDefault current
${G_myName} ${extraInfo} -i setAsDefault emacsNext
${G_myName} ${extraInfo} -i setAsDefault emacs31
${G_myName} ${extraInfo} -i setAsDefault emacs30
${G_myName} ${extraInfo} -i setAsDefault emacs29
${G_myName} ${extraInfo} -i setAsDefault emacs28
${G_myName} ${extraInfo} -i setAsDefault emacs27
${G_myName} ${extraInfo} -i setAsDefault emacs26
$( examplesSeperatorChapter "Tree-Sitter -- Obtain Sources, Build and Install" )
${G_myName} ${extraInfo} -i srcBuildAndInstallTreeSitter
_EOF_
}

noArgsHook() {
  vis_examples
}

_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Config Params*  :: /Configuration Parameters/  [[elisp:(org-cycle)][| ]]
_CommentEnd_



#
# binPkgName
#

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Func      ::  vis_srcPkgSpecPrep    [[elisp:(org-cycle)][| ]]
_CommentEnd_


function vis_srcPkgSpecPrep {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
$1 is one of: latest current emacs29 emacs28 emacs27 emacs26
$2 is one of "git" or "tar"
_EOF_
    }
    EH_assert [[ $# -lt 3 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
        srcObtainForm="git"
    elif [ $# -eq 1 ] ; then
        srcPkgSelector="$1"
        srcObtainForm="git"
    elif [ $# -eq 2 ] ; then
        srcPkgSelector="$1"
        srcObtainForm="$2"
    else
        EH_problem "OOPS"
    fi
   
    opDo emacsVerCanonicalized    

    #
    # emacs31 comes in two forms. RELEASED is the default; DAILY must be asked for by name.
    #
    #   -i srcPkgSpecPrep emacs31           -> _git    -> tag emacs-31.1   (RELEASED)
    #   -i srcPkgSpecPrep emacs31 branch    -> _branch -> tip of emacs-31  (DAILY)
    #
    # Emacs makes real releases, so the tag is hardcoded here and there is deliberately NO
    # pin table for emacs sources. (Contrast doomPinTable in bleeLib.sh, which exists only
    # because doom makes no releases, so the emacs<->doom correlation has to be recorded
    # somewhere. An emacs tag records nothing we discovered --- "31.1" already denotes it.)
    #
    # Each form gets its OWN srcObtainBaseDir so released and daily trees coexist and neither
    # clone fails against the other's directory.
    #
    function srcPkgSpecPrep_emacs31_git {
        # RELEASED. The .50 in a version means development snapshot, so the emacs-31 BRANCH
        # reports 31.1.50 == "after 31.1, heading for 31.2" --- NOT the release. The tag is.
        srcPkgName="emacs-31.1"
        local srcGitTag="emacs-31.1"

        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        # --depth 1 against a TAG: cheap, and unlike a branch clone the tree can identify itself.
        obtainCmndLine="git clone  --depth 1 -b ${srcGitTag} https://git.savannah.gnu.org/git/emacs.git"
        prepCmndLine="echo Git cloned at tag ${srcGitTag}"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacs31_branch {
        # DAILY. Tip of the emacs-31 release branch --- a MOVING target that advances daily.
        # Use this to pick up a fix before it is released. Builds are NOT reproducible.
        srcPkgName="emacs-31"

        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        obtainCmndLine="git clone  --depth 1 -b ${srcPkgName} https://git.savannah.gnu.org/git/emacs.git"
        prepCmndLine="echo Git cloned at BRANCH TIP of ${srcPkgName} -- moving target, not reproducible"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacsNext_git {
        # BLEEDING EDGE -- tracks emacs MASTER, for testing latest features.
        #
        # Deliberately NOT reproducible: that is the entire point. Everything else in this
        # script is pinned to a release tag; emacsNext is the one that moves. Never use it
        # as a regression-rebuild baseline (Stage 4) and never make it emacsVerLatest.
        #
        # There is no fixed version number. master reports 32.0.50 as of <2026-09-07> and
        # will roll forward, so the version is derived from the built tree --- see
        # emacsVersionOfSelector. It installs as emacs-<major> like any other version, so
        # once built you use it via -p emacs=32 (blee, bleeDoomsManage.sh) exactly as usual.
        # doomPinTable has no entry for it, so it correctly gets an UNPINNED doom, which is
        # the right pairing for a bleeding-edge emacs.
        srcPkgName="emacs-next"

        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        # A daily target must UPDATE on re-obtain, not fail against an existing checkout the
        # way a bare "git clone" does. Hence a function rather than a one-shot command.
        obtainCmndLine="obtainOrUpdateSrc_emacsNext"
        prepCmndLine="echo Obtained emacs MASTER -- bleeding edge, version and content move"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacs30_git {
        # RELEASED -- tag emacs-30.2, the latest emacs-30 release as of <2026-09-07>.
        # Was "-b emacs-30", the branch tip, which reports 30.2.50 == a development snapshot
        # after 30.2, NOT the release. Same defect emacs31 had.
        srcPkgName="emacs-30.2"
        local srcGitTag="emacs-30.2"

        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        obtainCmndLine="git clone  --depth 1 -b ${srcGitTag} https://git.savannah.gnu.org/git/emacs.git"
        prepCmndLine="echo Git cloned at tag ${srcGitTag}"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacs30_branch {
        # DAILY -- tip of the emacs-30 release branch. Moving target, not reproducible.
        srcPkgName="emacs-30"

        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        obtainCmndLine="git clone  --depth 1 -b ${srcPkgName} https://git.savannah.gnu.org/git/emacs.git"
        prepCmndLine="echo Git cloned at BRANCH TIP of ${srcPkgName} -- moving target, not reproducible"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacs29_git {
        srcPkgName="emacs-29.4"
       
        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        distEmacsTarUrl="NA"
        
        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        # -- depth 1 of git clone, copies only the latest revision 
        #obtainCmndLine="git clone --depth 1 git://git.sv.gnu.org/emacs.git"
        #obtainCmndLine="obtainOrUpdateSrc_emacs29"
        #
        # obtainCmndLine="git clone --depth 1 -b ${srcPkgName} git://git.sv.gnu.org/emacs.git"
        obtainCmndLine="git clone  --depth 1 -b ${srcPkgName} https://git.savannah.gnu.org/git/emacs.git"
        prepCmndLine="echo Git cloned"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"

        buildConfigOptions="--with-tree-sitter --with-native-compilation=aot --with-x-toolkit=gtk3 --with-selinux --with-lcms2"
    }

    function srcPkgSpecPrep_emacs28_git {
        srcPkgName="emacs-28"
        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"


        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        # -- depth 1 of git clone, copies only the latest revision
        obtainCmndLine="git clone --single-branch -b ${srcPkgName} git://git.sv.gnu.org/emacs.git"
        prepCmndLine="echo Git cloned"
	
        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"
    }

    function srcPkgSpecPrep_emacs28_tar {
        srcPkgName="emacs-28.1"

        srcObtainForm="tar"
        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"

        distEmacsTarFile=${srcPkgName}.tar
        distEmacsTarUrl="http://ftp.gnu.org/pub/gnu/emacs/${distEmacsTarFile}.gz"

        obtainCmndLine="wget ${distEmacsTarUrl}"
        prepCmndLine="tar -zxf ${distEmacsTarFile}.gz"

        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/${srcPkgName}"
        srcBuildScript="vis_srcBuild_28"
    }

    function srcPkgSpecPrep_emacs27_git {
        srcPkgName="emacs-27"
        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"

        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        # -- depth 1 of git clone, copies only the latest revision 
        obtainCmndLine="git clone --single-branch -b emacs-27 git://git.sv.gnu.org/emacs.git"

        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/emacs"        
    }

    function srcPkgSpecPrep_emacs27_tar {
        srcPkgName="emacs-27"
        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}-tar"

        distEmacsTarFile=${srcPkgName}.tar
        distEmacsTarUrl="http://ftp.gnu.org/pub/gnu/emacs/${distEmacsTarFile}.gz"
    }

    
    function srcPkgSpecPrep_dispatch {
        local emacsVer="$1"
        local srcObtainForm="$2"
        
        if [ "${srcObtainForm}" == "git" ] ; then
            # Default. Released sources -- a tag, hardcoded in the per-version _git function.
            opDo srcPkgSpecPrep_${emacsVer}_git
        elif [ "${srcObtainForm}" == "branch" ] ; then
            # Opt-in only. Tip of the release branch == today's daily. Not reproducible.
            opDo srcPkgSpecPrep_${emacsVer}_branch
        elif [ "${srcObtainForm}" == "tar" ] ; then
            # Historic. Release tarballs from ftp.gnu.org. Only emacs28 has a _tar form.
            opDo srcPkgSpecPrep_${emacsVer}_tar
        else
            EH_problem "Bad srcObtainForm -- specify srcObtainForm='git|branch|tar'"
            lpReturn 101
        fi
    }

    if [ "${srcPkgSelector}" == "emacsNext" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacsNext ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs31" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacs31 ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs30" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacs30 ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs29" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacs29 ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs28" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacs28 ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs27" ] ; then
        opDoRet srcPkgSpecPrep_dispatch emacs27 ${srcObtainForm}

    elif [ "${srcPkgSelector}" == "emacs-26" ] ; then
        # http://ftp.gnu.org/pub/gnu/emacs/
        srcPkgName="emacs-26.3"
        srcObtainBaseDir="/bisos/var/srcPkgs/${srcPkgName}"
        
        distEmacsTarFile=${srcPkgName}.tar
        distEmacsTarUrl="http://ftp.gnu.org/pub/gnu/emacs/${distEmacsTarFile}.gz"

        obtainCmndLine="wget ${distEmacsTarUrl}"
        prepCmndLine="tar -zxf ${distEmacsTarFile}.gz"

        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}/${srcPkgName}"
        srcBuildScript="vis_srcBuild_26"

        srcInstallScript="vis_srcBinInstall_common"     

    elif [ "${srcPkgSelector}" == "emacs-25" ] ; then           
        srcPkgName="emacs-25.1"
        srcBuildScript=""
        srcBuildScriptTmpDir=/tmp/"${srcPkgName}"
        srcBuildBaseDir="/bisos/var/srcPkgs/${srcPkgName}-tar"

        distEmacsTarFile=${srcPkgName}.tar
        distEmacsTarUrl="http://ftp.gnu.org/pub/gnu/emacs/${distEmacsTarFile}.gz"
    else
        EH_problem "Bad srcPkgSelector=${srcPkgSelector}"
    fi

    # NOTYET split the description based on srcObtainForm
    
    echo "${srcPkgName}"
    echo "srcObtainForm=${srcObtainForm}"    
    echo "distEmacsTarUrl=${distEmacsTarUrl}"
    echo "srcObtainBaseDir=${srcObtainBaseDir}"
    echo "srcBuildBaseDir=${srcBuildBaseDir}"
    echo "obtainCmndLine=${obtainCmndLine}"
    echo "prepCmndLine=${prepCmndLine}"    

    lpReturn
}       


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Setup Build  Environment/ srcEnvSetup  -- apt-get needed packages [[elisp:(org-cycle)][| ]]
_CommentEnd_

####+BEGINNOT: blee:bxPanel:runResult :outLevel 1  :command "apt-cache depends emacs25"  :results nil :comment "List of needed packages for emacs" :afterComment ""
_CommentBegin_
* TODO [[elisp:(show-all)][(>]] [[elisp:(blee:menu-sel:outline:popupMenu)][+-]] [[elisp:(blee:menu-sel:navigation:popupMenu)][==]]     [[elisp:(lsip-local-run-command "apt-cache depends emacs25")][apt-cache depends emacs25]] ~||~  =List of needed packages for emacs=   [[elisp:(org-shifttab)][<)]] E|
_CommentEnd_
####+END:

function obtainOrUpdateSrc_emacsNext {
    # Referenced as obtainCmndLine by srcPkgSpecPrep_emacsNext_git.
    # Clone once; thereafter fetch+reset so that a re-obtain picks up today's master.
    # Absolute paths throughout, since this runs via inBaseDirDo.
    local nextBase="/bisos/var/srcPkgs/emacs-next"
    local nextSrc="${nextBase}/emacs"

    if [ ! -d "${nextSrc}" ] ; then
        opDoExit mkdir -p ${nextBase}
        inBaseDirDo ${nextBase} git clone --depth 1 -b master https://git.savannah.gnu.org/git/emacs.git
    else
        inBaseDirDo ${nextSrc} git fetch --depth 1 origin master
        inBaseDirDo ${nextSrc} git reset --hard FETCH_HEAD
    fi

    if [ ! -d "${nextSrc}" ] ; then
        EH_problem "obtainOrUpdateSrc_emacsNext failed -- missing ${nextSrc}"
        lpReturn 101
    fi

    local nextHead=$( git -C ${nextSrc} log -1 --format='%h %ci' )
    local nextVer=$( grep -m1 "^AC_INIT" ${nextSrc}/configure.ac | sed -e 's/.*GNU Emacs\], *\[//' -e 's/\].*//' )
    ANT_raw "emacsNext now at: ${nextHead} -- reports version ${nextVer}"

    lpReturn
}

function emacsVersionOfSelector {
    # Returns the emacs MAJOR version that ${srcPkgSelector} installs as.
    #
    # For emacsNN this is simply NN --- the historic ${srcPkgSelector##emacs}.
    # For emacsNext there IS no fixed number: it tracks master, which today reports 32.0.50
    # and will become 33.x in due course. So read it out of the obtained source tree's
    # configure.ac (AC_INIT([GNU Emacs], [32.0.50], ...)) rather than hardcoding anything.
    #
    # Callers must have run vis_srcPkgSpecPrep first, so srcBuildBaseDir is set.
    local result="${srcPkgSelector##emacs}"

    if [ "${result}" == "Next" ] ; then
        result=""
        if [ -f "${srcBuildBaseDir}/configure.ac" ] ; then
            result=$( grep -m1 "^AC_INIT" ${srcBuildBaseDir}/configure.ac \
                          | sed -e 's/.*GNU Emacs\], *\[//' -e 's/\..*//' )
        fi
        if [ -z "${result}" ] ; then
            EH_problem "emacsNext: cannot determine version -- missing ${srcBuildBaseDir}/configure.ac"
            EH_problem "Run -i srcPkgObtain emacsNext first."
        fi
    fi

    echo ${result}
}

function emacsVerCanonicalized {
    if [ "${srcPkgSelector}" == "latest" ] ; then
        srcPkgSelector=${emacsVerLatest}
    elif [ "${srcPkgSelector}" == "current" ] ; then
        srcPkgSelector=${emacsVerCurrent}
    else
        opDo doNothing
    fi
}



_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcEnvSetup    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcEnvSetup {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized    
    
    opDo vis_srcEnvSetup_${srcPkgSelector}

    lpReturn
}       

function vis_srcEnvSetup_buildPreRequisites {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
If needed, this should become opRunDistGeneration specific
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    opDo apt-get -y install  git-core
    opDo apt-get -y install  git
    
    opDo apt-get -y install  autoconf
    opDo apt-get -y install  automake
    opDo apt-get -y install  libtool
    opDo apt-get -y install  texinfo
    opDo apt-get -y install  build-essential
    opDo apt-get -y install  xorg-dev
}    

function vis_srcEnvSetup_distroGeneration {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_

Based on the standard distribution of emacs for the distro and distroGeneration We use the
standard emacs as distributed on distroGeneration as a starting point.

We install needed development packages with "sudo apt-get -y build-dep emacs". This
dependes on deb-src in /etc/apt/sources.list.
Run:
  debAptSourcesManage.sh -h -v -n showRun -i enableDebSrc
to enable deb-src.

We also make sure that needed run time packages are in place based on:

At this time, this script supports: 
    Ubuntu 20.04, Ubuntu 18.04, Ubuntu 16.04
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]
    local retVal=0

    lpDo debAptSourcesManage.sh -h -v -n showRun -i verifyDebSrc
    retVal=$?
    
    if [ ${retVal} != 0 ] ; then
        lpDo debAptSourcesManage.sh -h -v -n showRun -i enableDebSrc
    fi

    # With sources enabled, we now can run: apt-get -y build-dep emacs

    if [ "${opRunDistGeneration}" == "2004" ] ; then
        
        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs
        
        # On a fresh ubuntu 20.04 system -- for emacs-gtk is emacs26 as distributed with 20.04
        # The following NEW packages will be installed:
        # autopoint debhelper dh-autoreconf dh-strip-nondeterminism dwz imagemagick
        # imagemagick-6.q16 libacl1-dev libasound2-dev libattr1-dev libbz2-dev
        # libdebhelper-perl libdjvulibre-dev libexif-dev libfile-stripnondeterminism-perl
        # libgpm-dev libilmbase-dev liblcms2-dev liblockfile-bin liblockfile-dev
        # liblockfile1 liblqr-1-0-dev libm17n-dev libmagick++-6-headers libmagick++-6.q16-8
        # libmagick++-6.q16-dev libmagickcore-6-arch-config libmagickcore-6-headers
        # libmagickcore-6.q16-6-extra libmagickcore-6.q16-dev libmagickwand-6-headers
        # libmagickwand-6.q16-dev libopenexr-dev libotf-dev librsvg2-dev
        # libsub-override-perl libsystemd-dev libwmf-dev po-debconf quilt sharutils xaw3dg
        # xaw3dg-dev xutils-dev
        #
        
        # emacs-gtk is emacs26 as distributed with 20.04
        #  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs26 on 20.04) ------------
        # -------- Run Time Pkgs -----------
        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg8
        opDo apt-get -y install  liblcms2-2
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-6
        opDo apt-get -y install  libmagickwand-6.q16-6
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libsystemd0
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo6
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libxext6
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs26 on ubuntu 20.04) ------------

    elif [ "${opRunDistGeneration}" == "1804" ] ; then

        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs25
        
        # On a fresh ubuntu 18.04 system
        # The following NEW packages will be installed:
        # 

        # emacs25 as distributed with 18.04
        #  apt-cache depends emacs25 | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs25 on 18.04) ------------
        # -------- Run Time Pkgs -----------
        opDo apt-get -y install  gconf-service
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgconf-2-4
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg8
        opDo apt-get -y install  liblockfile1
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-3
        opDo apt-get -y install  libmagickwand-6.q16-3
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo5
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libx11-xcb1
        opDo apt-get -y install  libxcb1
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs25 on ubuntu 18.04) ------------
        
    elif [ "${opRunDistGeneration}" == "1604" ] ; then

        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs24
        
        # On a fresh ubuntu 16.04 system
        # The following NEW packages will be installed:
        # 
        # bsd-mailx gir1.2-gconf-2.0 libacl1-dev libasound2-dev libattr1-dev libbz2-dev
        # libdjvulibre-dev libexif-dev libgconf2-dev libgpm-dev libgraphviz-dev
        # libgvc6-plugins-gtk libilmbase-dev libjasper-dev liblcms2-dev liblockfile-dev
        # liblqr-1-0-dev libmagick++-6-headers libmagick++-6.q16-dev libmagick++-dev
        # libmagickcore-6-arch-config libmagickcore-6-headers libmagickcore-6.q16-dev
        # libmagickwand-6-headers libmagickwand-6.q16-dev libopenexr-dev libselinux1-dev
        # libsepol1-dev libwmf-dev libxdot4 quilt xaw3dg-dev xutils-dev

        # emacs24 as distributed with 16.04
        #  apt-cache depends emacs24 | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs24 on 16.04) ------------
        # -------- Run Time Pkgs -----------
        opDo apt-get -y install  gconf-service
        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgconf-2-4
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg8
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-2
        opDo apt-get -y install  libmagickwand-6.q16-2
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpng12-0
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo5
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs24 on ubuntu 16.04) ------------

    elif [ "${opRunDistGeneration}" == "10" ] ; then

        #
        # This is debain 10 (buster_
        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs
        
        # emacs (26) as distributed with Debian 10
        #  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs 26 on Debian 10) ------------
        # -------- Run Time Pkgs -----------

        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libatk1.0-0
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo-gobject2
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgomp1
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg62-turbo
        opDo apt-get -y install  liblcms2-2
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-6
        opDo apt-get -y install  libmagickwand-6.q16-6
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpangocairo-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libsystemd0
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo6
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libx11-xcb1
        opDo apt-get -y install  libxcb1
        opDo apt-get -y install  libxext6
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxinerama1
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrandr2
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs (26) on Debian 10) ------------

    elif [ "${opRunDistGeneration}" == "11" ] ; then

        #
        # This is debain 11 (buster_
        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs

        # emacs (26) as distributed with Debian 11
        #  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs 26 on Debian 11) ------------
        # -------- Run Time Pkgs -----------

        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libatk1.0-0
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo-gobject2
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgomp1
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg62-turbo
        opDo apt-get -y install  liblcms2-2
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-6
        opDo apt-get -y install  libmagickwand-6.q16-6
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpangocairo-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libsystemd0
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo6
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libx11-xcb1
        opDo apt-get -y install  libxcb1
        opDo apt-get -y install  libxext6
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxinerama1
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrandr2
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs (26) on Debian 11) ------------

    elif [ "${opRunDistGeneration}" == "12" ] ; then

        #
        # This is debain 11 (buster_
        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs

        # emacs (26) as distributed with Debian 11
        #  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs 26 on Debian 11) ------------
        # -------- Run Time Pkgs -----------

        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libatk1.0-0
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo-gobject2
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgomp1
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg62-turbo
        opDo apt-get -y install  liblcms2-2
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-6
        opDo apt-get -y install  libmagickwand-6.q16-6
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpangocairo-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libsystemd0
        opDo apt-get -y install  libtiff5
        opDo apt-get -y install  libtinfo6
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libx11-xcb1
        opDo apt-get -y install  libxcb1
        opDo apt-get -y install  libxext6
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxinerama1
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrandr2
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs (26) on Debian 11) ------------

    elif [ "${opRunDistGeneration}" == "13" ] ; then

        #
        # This is debian 13 (trixie)
        # -------- Development Pkgs -----------
        #
        opDo apt-get -y build-dep emacs

        # emacs as distributed with Debian 13
        #  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'
        # ----- BEGIN  (emacs on Debian 13) ------------
        # -------- Run Time Pkgs -----------

        opDo apt-get -y install  libacl1
        opDo apt-get -y install  libasound2
        opDo apt-get -y install  libatk1.0-0
        opDo apt-get -y install  libc6
        opDo apt-get -y install  libcairo-gobject2
        opDo apt-get -y install  libcairo2
        opDo apt-get -y install  libdbus-1-3
        opDo apt-get -y install  libfontconfig1
        opDo apt-get -y install  libfreetype6
        opDo apt-get -y install  libgdk-pixbuf2.0-0
        opDo apt-get -y install  libgif7
        opDo apt-get -y install  libglib2.0-0
        opDo apt-get -y install  libgnutls30
        opDo apt-get -y install  libgomp1
        opDo apt-get -y install  libgpm2
        opDo apt-get -y install  libgtk-3-0
        opDo apt-get -y install  libice6
        opDo apt-get -y install  libjpeg62-turbo
        opDo apt-get -y install  liblcms2-2
        opDo apt-get -y install  libm17n-0
        opDo apt-get -y install  libmagickcore-6.q16-6
        opDo apt-get -y install  libmagickwand-6.q16-6
        opDo apt-get -y install  libotf0
        opDo apt-get -y install  libpango-1.0-0
        opDo apt-get -y install  libpangocairo-1.0-0
        opDo apt-get -y install  libpng16-16
        opDo apt-get -y install  librsvg2-2
        opDo apt-get -y install  libselinux1
        opDo apt-get -y install  libsm6
        opDo apt-get -y install  libsystemd0
        opDo apt-get -y install  libtiff6
        opDo apt-get -y install  libtinfo6
        opDo apt-get -y install  libx11-6
        opDo apt-get -y install  libx11-xcb1
        opDo apt-get -y install  libxcb1
        opDo apt-get -y install  libxext6
        opDo apt-get -y install  libxfixes3
        opDo apt-get -y install  libxft2
        opDo apt-get -y install  libxinerama1
        opDo apt-get -y install  libxml2
        opDo apt-get -y install  libxpm4
        opDo apt-get -y install  libxrandr2
        opDo apt-get -y install  libxrender1
        opDo apt-get -y install  zlib1g
        # ----- END  (emacs on Debian 13) ------------

    else
        EH_problem "Unsupported Distro and DistroGeneration=${opRunDistGeneration}"
    fi
}

# <2026-09-07> These all delegate to one dependency set, which dispatches on the DEBIAN
# generation (opRunDistGeneration), not on the emacs version. The old name
# vis_srcEnvSetup_emacs27 was misleading: it is not emacs-27 specific and never was --- it is
# where the Deb 12/13 + libgccjit logic lives. Renamed to say what it is; the emacs27 name is
# kept as a thin alias so nothing that called it by name breaks.
function vis_srcEnvSetup_emacsNext { opDo vis_srcEnvSetup_debianDeps; }
function vis_srcEnvSetup_emacs31 { opDo vis_srcEnvSetup_debianDeps; }
function vis_srcEnvSetup_emacs30 { opDo vis_srcEnvSetup_debianDeps; }
function vis_srcEnvSetup_emacs29 { opDo vis_srcEnvSetup_debianDeps; }
function vis_srcEnvSetup_emacs28 { opDo vis_srcEnvSetup_debianDeps; }
function vis_srcEnvSetup_emacs27 { opDo vis_srcEnvSetup_debianDeps; }  # legacy alias
    

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcEnvSetup_27    [[elisp:(org-cycle)][| ]]
_CommentEnd_

#  apt-cache depends emacs-gtk | grep Depends: | grep -v emacs | cut -d ':' -f 2 | sed -e 's/^/opDo apt-get -y install /'

function vis_srcEnvSetup_debianDeps {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
** Install emacs build dependencies. Dispatches on the DEBIAN generation
(opRunDistGeneration), NOT on the emacs version --- every supported emacs version
uses the same dependency set for a given Debian generation.
Was named vis_srcEnvSetup_emacs27, which was misleading.
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;

    opDo vis_srcEnvSetup_buildPreRequisites

    opDo vis_srcEnvSetup_distroGeneration    
    
    if [ "${opRunDistGeneration}" == "2004" ] ; then
        #

        opDo apt-get -y install  libjpeg-dev
        opDo apt-get -y install  libtiff-dev
        opDo apt-get -y install  libncurses5-dev
        opDo apt-get -y install  libgif-dev
        opDo apt-get -y install  libpng-dev
        opDo apt-get -y install  librsvg2-dev
        opDo apt-get -y install  libotf-dev
        
        opDo apt-get -y install  libgnutls28-dev # NOTYET double check on need for this

        opDo apt-get -y install  libwebkit2gtk-4.0-dev
        opDo apt-get -y install  libwebkit2gtk-4.0-37-gtk2  # NOTYET, is this needed

        opDo apt-get -y install  libm17n-dev
        opDo apt-get -y install  libharfbuzz-dev     # shaping for farsi/arabic

    elif [ "${opRunDistGeneration}" == "10" ] ; then
        #

        opDo apt-get -y install  libjpeg-dev
        opDo apt-get -y install  libtiff-dev
        opDo apt-get -y install  libncurses5-dev
        opDo apt-get -y install  libgif-dev
        opDo apt-get -y install  libpng-dev
        opDo apt-get -y install  librsvg2-dev
        opDo apt-get -y install  libotf-dev
        
        opDo apt-get -y install  libgnutls28-dev # NOTYET double check on need for this

        opDo apt-get -y install  libwebkit2gtk-4.0-dev
        opDo apt-get -y install  libwebkit2gtk-4.0-37-gtk2  # NOTYET, is this needed

        opDo apt-get -y install  libm17n-dev
        opDo apt-get -y install  libharfbuzz-dev     # shaping for farsi/arabic

    elif [ "${opRunDistGeneration}" == "11" ] ; then
        #

        opDo apt-get -y install  libjpeg-dev
        opDo apt-get -y install  libtiff-dev
        opDo apt-get -y install  libncurses5-dev
        opDo apt-get -y install  libgif-dev
        opDo apt-get -y install  libpng-dev
        opDo apt-get -y install  librsvg2-dev
        opDo apt-get -y install  libotf-dev

        opDo apt-get -y install  libgnutls28-dev # NOTYET double check on need for this

        opDo apt-get -y install  libwebkit2gtk-4.0-dev
        opDo apt-get -y install  libwebkit2gtk-4.0-37  # NOTYET, is this needed

        opDo apt-get -y install  libm17n-dev
        opDo apt-get -y install  libharfbuzz-dev     # shaping for farsi/arabic

    elif [ "${opRunDistGeneration}" == "12" ] ; then
        #

        opDo apt-get -y install  libjpeg-dev
        opDo apt-get -y install  libtiff-dev
        opDo apt-get -y install  libncurses5-dev
        opDo apt-get -y install  libgif-dev
        opDo apt-get -y install  libpng-dev
        opDo apt-get -y install  librsvg2-dev
        opDo apt-get -y install  libotf-dev

        opDo apt-get -y install  libgnutls28-dev # NOTYET double check on need for this

        # <2026-09-07> libwebkit2gtk-4.1-dev REMOVED. It is only needed for --with-xwidgets,
        # which we do not pass, so it was a large dependency bought for nothing (HAVE_XWIDGETS
        # was undef). Blee/BISOS policy parallels Debian here: Debian's own emacs-gtk enables
        # cairo/gtk3/harfbuzz but deliberately NOT xwidgets, because an embedded WebKit fault
        # is an Emacs fault. Use eww for in-buffer browsing. See <<xwidgetsPolicy>> below.

        # <2026-09-07> These three were previously obtained TRANSITIVELY through
        # libwebkit2gtk-4.1-dev. When that was dropped, configure silently fell back to
        # the Lucid toolkit and dropped SQLITE3 and DBUS. They are now explicit.
        opDo apt-get -y install  libgtk-3-dev     # X toolkit -- without it configure falls back to Lucid
        opDo apt-get -y install  libsqlite3-dev   # HAVE_SQLITE3 -- org-roam, forge, etc.
        opDo apt-get -y install  libdbus-1-dev    # HAVE_DBUS -- notifications, secrets service

        opDo apt-get -y install  libselinux1-dev  # Debian's emacs has LIBSELINUX; preserves contexts

        # <2026-09-07> libacl1-dev: POSIX ACLs. file-acl/set-file-acl are defined even WITHOUT
        # this and silently return nil, so an ACL on a file is dropped when emacs saves it
        # (emacs writes a temp file and renames over the original). Debian's emacs-gtk has ACL.
        # Verified: on a file carrying "user:nobody:rw-", debian's emacs reports the ACL and an
        # ACL-less build reports nil. Matters here because /bisos is shared across accounts.
        opDo apt-get -y install  libacl1-dev

        # <2026-09-07> liblcms2-dev: Little CMS 2 -- gives lcms-cie-de2000 (CIEDE2000 perceptual
        # colour difference) and the lcms-xyz->jch / lcms-temp->white-point family. Debian has
        # LCMS2. Nothing in blee uses it today; taken for parity, and it needs --with-lcms2
        # passed explicitly (unlike ACL, it is not enabled by mere autodetection).
        opDo apt-get -y install  liblcms2-dev

        # DELIBERATELY NOT INSTALLED: libgpm-dev. GPM is mouse support on the bare Linux
        # virtual console only. Inside a terminal emulator or over ssh emacs uses
        # xterm-mouse-mode, which needs no gpm; blee references xterm-mouse and never
        # gpm-mouse/t-mouse, the gpm daemon is not installed and /dev/gpmctl does not exist.
        # Debian enables it because Debian ships to console users. We do not.

        opDo apt-get -y install  libm17n-dev
        opDo apt-get -y install  libharfbuzz-dev     # shaping for farsi/arabic

        # libgccjit must match the default gcc major version -- needed for --with-native-compilation
        local gccMajorVer=$( gcc -dumpversion | cut -d '.' -f 1 )
        opDo apt-get -y install  gcc-${gccMajorVer}
        opDo apt-get -y install  libgccjit-${gccMajorVer}-dev

    elif [ "${opRunDistGeneration}" == "13" ] ; then
        #

        opDo apt-get -y install  libjpeg-dev
        opDo apt-get -y install  libtiff-dev
        opDo apt-get -y install  libncurses-dev
        opDo apt-get -y install  libgif-dev
        opDo apt-get -y install  libpng-dev
        opDo apt-get -y install  librsvg2-dev
        opDo apt-get -y install  libotf-dev

        opDo apt-get -y install  libgnutls28-dev # NOTYET double check on need for this

        # <2026-09-07> libwebkit2gtk-4.1-dev REMOVED -- see the Deb 12 block above and
        # <<xwidgetsPolicy>>. Not passed to configure, so it bought nothing.

        # <2026-09-07> These three were previously obtained TRANSITIVELY through
        # libwebkit2gtk-4.1-dev. When that was dropped, configure silently fell back to
        # the Lucid toolkit and dropped SQLITE3 and DBUS. They are now explicit.
        opDo apt-get -y install  libgtk-3-dev     # X toolkit -- without it configure falls back to Lucid
        opDo apt-get -y install  libsqlite3-dev   # HAVE_SQLITE3 -- org-roam, forge, etc.
        opDo apt-get -y install  libdbus-1-dev    # HAVE_DBUS -- notifications, secrets service

        opDo apt-get -y install  libselinux1-dev  # Debian's emacs has LIBSELINUX; preserves contexts

        # <2026-09-07> libacl1-dev: POSIX ACLs. file-acl/set-file-acl are defined even WITHOUT
        # this and silently return nil, so an ACL on a file is dropped when emacs saves it
        # (emacs writes a temp file and renames over the original). Debian's emacs-gtk has ACL.
        # Verified: on a file carrying "user:nobody:rw-", debian's emacs reports the ACL and an
        # ACL-less build reports nil. Matters here because /bisos is shared across accounts.
        opDo apt-get -y install  libacl1-dev

        # <2026-09-07> liblcms2-dev: Little CMS 2 -- gives lcms-cie-de2000 (CIEDE2000 perceptual
        # colour difference) and the lcms-xyz->jch / lcms-temp->white-point family. Debian has
        # LCMS2. Nothing in blee uses it today; taken for parity, and it needs --with-lcms2
        # passed explicitly (unlike ACL, it is not enabled by mere autodetection).
        opDo apt-get -y install  liblcms2-dev

        # DELIBERATELY NOT INSTALLED: libgpm-dev. GPM is mouse support on the bare Linux
        # virtual console only. Inside a terminal emulator or over ssh emacs uses
        # xterm-mouse-mode, which needs no gpm; blee references xterm-mouse and never
        # gpm-mouse/t-mouse, the gpm daemon is not installed and /dev/gpmctl does not exist.
        # Debian enables it because Debian ships to console users. We do not.

        opDo apt-get -y install  libm17n-dev
        opDo apt-get -y install  libharfbuzz-dev     # shaping for farsi/arabic

        # libgccjit must match the default gcc major version -- needed for --with-native-compilation
        local gccMajorVer=$( gcc -dumpversion | cut -d '.' -f 1 )
        opDo apt-get -y install  gcc-${gccMajorVer}
        opDo apt-get -y install  libgccjit-${gccMajorVer}-dev

    elif [ "${opRunDistGeneration}" == "1804" ] ; then
        #

        opDo apt-get -y install libgif-dev      # NOTYET double check on need for this
        opDo apt-get -y install libgnutls28-dev # NOTYET double check on need for this
        opDo apt-get -y install libwebkit2gtk-4.0-dev   
        opDo apt-get -y install libwebkit2gtk-4.0-37-gtk2       
        opDo apt-get -y install libharfbuzz-dev     # shaping for farsi/arabic

    elif [ "${opRunDistGeneration}" == "1604" ] ; then
        #
        opDo apt-get -y install libgif-dev      # NOTYET double check on need for this
        opDo apt-get -y install libgnutls28-dev # NOTYET double check on need for this
        opDo apt-get -y install libwebkit2gtk-4.0-dev   
        opDo apt-get -y install libwebkit2gtk-4.0-37-gtk2  # libwebkit2gtk-4.0-dev      
        opDo apt-get -y install libharfbuzz-dev     # shaping for farsi/arabic

    else
        EH_problem "Unsupported Distro and Generation -- ${opRunDistGeneration}"
    fi
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcEnvSetup_26    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcEnvSetup_26 {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;

    opDo apt-get -y install  git-core
    opDo apt-get -y install  git
    opDo apt-get -y install  autoconf
    opDo apt-get -y install  texinfo
    opDo apt-get -y install  libncurses5-dev
    opDo apt-get -y install  build-essential
    opDo apt-get -y install  xorg-dev
    opDo apt-get -y install  libjpg-dev
    opDo apt-get -y install  libgif-dev
    opDo apt-get -y install  libtiff-dev
    opDo apt-get -y install  libm17n-dev
    opDo apt-get -y install  libpng12-dev
    opDo apt-get -y install  librsvg2-dev
    opDo apt-get -y install  libotf-dev

    opDo apt-get -y install  libgtk-3-dev
    opDo apt-get -y install  libwebkitgtk-3.0-dev
}



_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcEnvSetup_25    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcEnvSetup_25 {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;

    opDo apt-get -y install  git-core
    opDo apt-get -y install  git
    opDo apt-get -y install  autoconf
    opDo apt-get -y install  texinfo
    opDo apt-get -y install  libncurses5-dev
    opDo apt-get -y install  build-essential
    opDo apt-get -y install  xorg-dev
    opDo apt-get -y install  libjpg-dev
    opDo apt-get -y install  libgif-dev
    opDo apt-get -y install  libtiff-dev
    opDo apt-get -y install  libm17n-dev
    opDo apt-get -y install  libpng12-dev
    opDo apt-get -y install  librsvg2-dev
    opDo apt-get -y install  libotf-dev

    opDo apt-get -y install  libgtk-3-dev
    opDo apt-get -y install  libwebkitgtk-3.0-dev
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcEnvSetup_24    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcEnvSetup_24 {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;

    opDo apt-get -y install  git-core
    opDo apt-get -y install  git
    opDo apt-get -y install  autoconf
    opDo apt-get -y install  texinfo
    opDo apt-get -y install  libncurses5-dev
    opDo apt-get -y install  build-essential
    opDo apt-get -y install  xorg-dev
    opDo apt-get -y install  libgtk2.0-dev
    opDo apt-get -y install  libjpg-dev
    opDo apt-get -y install  libgif-dev
    opDo apt-get -y install  libtiff-dev
    opDo apt-get -y install  libm17n-dev
    opDo apt-get -y install  libpng12-dev
    opDo apt-get -y install  librsvg2-dev
    opDo apt-get -y install  libotf-dev
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Obtain Sources/ [[elisp:(org-cycle)][| ]]
_CommentEnd_




_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcPkgObtain    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcPkgObtain {    
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized    
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    opDoExit mkdir -p ${srcObtainBaseDir}

    inBaseDirDo ${srcObtainBaseDir} ${obtainCmndLine}
    inBaseDirDo ${srcObtainBaseDir} ${prepCmndLine}

}

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || IIC       ::  vis_obtainOrUpdateSrc_emacs29    [[elisp:(org-cycle)][| ]]
_CommentEnd_


function obtainOrUpdateSrc_emacs29_OBSOLETE {
   G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
Temporary support for inclusion of Farsi Tutorial
is included.
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    local cwd=$( pwd )
    local emacsDir=$( FN_absolutePathGet ./emacs )
    local gitDir=$( inBaseDirDo ${emacsDir} git rev-parse --show-toplevel )

    # https://github.com/bx-blee/tutorials
    local tutorialsBase="/bisos/git/bxRepos/blee/tutorials/emacs"

    function tutorialPersianAdd {
        # lpDo echo SKIPPING tutorialPersianAddReal
        lpDo tutorialPersianAddReal
    }


    function tutorialPersianAddReal {
       lpDo cp ${tutorialsBase}/persian.el ${emacsDir}/lisp/language/persian.el
       lpDo cp ${tutorialsBase}/TUTORIAL.fa ${emacsDir}/etc/tutorials/TUTORIAL.fa
       # Make sure ${tutorialsBase}/loadup.el is up-to-date
       # diff ${tutorialsBase}/loadup.el ${emacsDir}/lisp/loadup.el ## should only be (load "language/persian")
       lpDo cp ${tutorialsBase}/loadup.el ${emacsDir}/lisp/loadup.el
    }

    function tutorialPersianDelete {
        inBaseDirDo ${emacsDir} rm lisp/loadup.el  # git pull brings over the original
    }

    if [ -d "${emacsDir}" ] ; then
        if [ "${emacsDir}" == "${gitDir}" ] ; then
            lpDo tutorialPersianDelete
            inBaseDirDo ${emacsDir} git pull
            lpDo tutorialPersianAdd
        else
            EH_problem "${emacsDir} is not a git base"
            lpReturn 101
        fi
    else
        # -- depth 1 of git clone, copies only the latest revision      
        #lpDo git clone --depth 1 git://git.sv.gnu.org/emacs.git
        lpDo git clone --single-branch -b emacs-29 git://git.sv.gnu.org/emacs.git
        lpDo tutorialPersianAdd
    fi
    lpReturn
}       




_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcPkgPrep    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcPkgPrepDefunct {    
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
This can likely be eliminated and absorbed in obtainSrc
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    inBaseDirDo ${srcObtainBaseDir} ${prepCmndLine}
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Build From Sources/ [[elisp:(org-cycle)][| ]]
_CommentEnd_


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuild {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized    
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}    

    opDo vis_srcBuild_${srcPkgSelector}
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_latest    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuildAndInstallTreeSitter {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="emacs29"
    else
        srcPkgSelector="$1"
    fi

    local srcTreeSitterBaseDir="/bisos/var/srcPkgs/emacsTreeSitter"

    # <2026-09-07> tree-sitter is now PINNED to a release tag.
    #
    # It used to clone master with no -b, so a build picked up whatever upstream happened to
    # be that day -- we landed on a "nightly" tag dated 2 days before the build. That is
    # non-reproducible, which defeats the regression-rebuild goal of Stage 4.
    #
    # tree-sitter DOES make releases, so per the same rule used for the emacs sources the tag
    # is hardcoded here and there is no pin table. (Contrast doomPinTable in bleeLib.sh, which
    # exists only because doom makes no releases.)
    #
    # Debian 12 ships libtree-sitter-dev 0.20.7, which would be the more Debian-parallel
    # choice, but it is from 2023 and old enough to limit grammar ABI compatibility for
    # emacs 30/31. Building the pinned release keeps us current AND reproducible.
    local srcTreeSitterTag="v0.27.0"

    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    opDoExit mkdir -p ${srcTreeSitterBaseDir}

    # Idempotent: clone once, then move the existing checkout to the pinned tag. Previously
    # this re-cloned on EVERY build; the clone failed against the existing directory and the
    # build then silently proceeded with whatever was already checked out.
    if [ ! -d "${srcTreeSitterBaseDir}/tree-sitter" ] ; then
        inBaseDirDo ${srcTreeSitterBaseDir} git clone https://github.com/tree-sitter/tree-sitter.git
    fi

    inBaseDirDo ${srcTreeSitterBaseDir}/tree-sitter git fetch --tags
    inBaseDirDo ${srcTreeSitterBaseDir}/tree-sitter git checkout ${srcTreeSitterTag}

    local srcTreeSitterBuildDir="${srcTreeSitterBaseDir}/tree-sitter"

    inBaseDirDo ${srcTreeSitterBuildDir} make

    inBaseDirDo ${srcTreeSitterBuildDir} sudo make install
}

function vis_srcBuild_emacsNext { opDo vis_srcBuild_default; }
function vis_srcBuild_emacs31 { opDo vis_srcBuild_default; }
function vis_srcBuild_emacs30 { opDo vis_srcBuild_default; }
function vis_srcBuild_emacs29 { opDo vis_srcBuild_default; }
function vis_srcBuild_emacs28 { opDo vis_srcBuild_default; }
function vis_srcBuild_emacs27 { opDo vis_srcBuild_default; }

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_latest    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuild_default {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    lpDo vis_srcBuildAndInstallTreeSitter ${srcPkgSelector}

    if [ ! -d ${srcBuildBaseDir} ] ; then
        EH_problem "Unreachable srcBuildBaseDir=${srcBuildBaseDir} -- Should have been created with srcObtain"
        return
    fi

    inBaseDirDo ${srcBuildBaseDir} ./autogen.sh

    # <<xwidgetsPolicy>> --- we deliberately do NOT pass --with-xwidgets.
    #
    # Blee/BISOS policy parallels Debian's. Debian's own emacs-gtk enables cairo, gtk3,
    # harfbuzz, selinux, native-compilation and more, but NOT xwidgets. The reason: an
    # xwidget embeds a live WebKitGTK widget IN the Emacs process, so a browser-engine
    # fault becomes an Emacs fault -- historically around frame deletion and exit, which
    # is exactly what a long-lived Blee session does constantly. Use eww for in-buffer
    # browsing. libwebkit2gtk-*-dev was removed from srcEnvSetup accordingly.
    #
    # Native compilation is =aot --- this is a DELIBERATE DIVERGENCE from Debian, which uses
    # bare --with-native-compilation. Debian ships to single-user desktops where a per-user
    # ~/.emacs.d/eln-cache is fine. BISOS installs one emacs into a SHARED /usr/local used by
    # many accounts on a node, so with bare native-comp every account re-JIT-compiles the same
    # ~1550 non-preloaded lisp files, and doom-blee's first run makes that worse. AOT compiles
    # them once into the system native-lisp dir. Cost: roughly 2-3x build time, once.
    #
    # NOTE: --with-native-compilation=aot is emacs 29+. emacs28 used make NATIVE_FULL_AOT=1
    # and its spec sets no buildConfigOptions at all, so it is unaffected by this.
    #
    # Also deliberately NOT passed: --with-mailutils (Debian passes it; we do not want it).
    inBaseDirDo ${srcBuildBaseDir} ./configure  ${buildConfigOptions}

    # -j: emacs parallelises well and this is the cheapest available speedup.
    inBaseDirDo ${srcBuildBaseDir} make -j$( nproc ) bootstrap
}

_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_25    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuild_26 {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    opDoExit cd ${srcBuildBaseDir}

    opDo ./configure
    opDo make
}




_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_25    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuild_25 {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    opDoExit cd ${srcBuildBaseDir}/${srcPkgName}

    opDo ./configure  --with-cairo --with-xwidgets --with-x-toolkit=gtk3
    opDo make
}



_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_24    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBuild_24 {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }
    EH_assert [[ $# -eq 0 ]]

    opDoExit cd ${srcBuildBaseDir}/${srcPkgName}

    opDo ./configure
    opDo make
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Install Results/ [[elisp:(org-cycle)][| ]]
_CommentEnd_


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBinInstall    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBinInstall {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}     

    opDo vis_srcBinInstall_common
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_latest    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBinInstall_common {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    if [ ! -d ${srcBuildBaseDir} ] ; then
        EH_problem "Unreachable srcBuildBaseDir=${srcBuildBaseDir}"
        return
    fi

    inBaseDirDo ${srcBuildBaseDir} sudo LD_LIBRARY_PATH=/usr/local/lib/ make install
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcBuild_latest    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcBinInstall_latest {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    if [ ! -d ${srcBuildBaseDir} ] ; then
        EH_problem "Unreachable srcBuildBaseDir=${srcBuildBaseDir}"
        return
    fi

    opDo vis_srcPkgSpecPrep ${srcPkgSelector}
    
    inBaseDirDo ${srcBuildBaseDir} sudo make install
}



_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Post Install/ [[elisp:(org-cycle)][| ]]
_CommentEnd_


_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_postInstall    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_postInstall {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
To be run after installation of emacs (vis_srcBinInstall)
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}     

    opDo vis_postInstall_common
}


function vis_postInstall_common {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
For example, for emacs-28 take care of the following:
  ln -s /usr/local/bin/emacs-28.0.50 /usr/local/bin/emacs-28
  mv /usr/local/bin/emacsclient  /usr/local/bin/emacsclient-28.0.50
  ln -s /usr/local/bin/emacsclient-28.0.50 /usr/local/bin/emacsclient-28
  rm /usr/local/bin/emacs # which was symlinked to /usr/local/bin/emacs-28.0.50
_EOF_
                       }

    local emacsVersion=$( emacsVersionOfSelector )   # emacsNN -> NN ; emacsNext -> from configure.ac
    
    local emacsProg=$( ls -t /usr/local/bin/emacs-${emacsVersion}.* | head -1 )

    # <2026-09-07> IDEMPOTENCY GUARD.
    # This function reads /usr/local/bin/emacsclient below, but further down it RENAMES that
    # same file to emacsclient-<fullVer>. So a second -i postInstall without an intervening
    # make install used to die with "Missing /usr/local/bin/emacsclient". Detect the
    # already-done state and report it instead of failing.
    if [ ! -f /usr/local/bin/emacsclient ] ; then
        if [ -f /usr/local/bin/emacsclient-${emacsVersion} ] ; then
            ANT_raw "postInstall already done for emacs-${emacsVersion} -- nothing to do."
            opDo ls -l /usr/local/bin/emacs-${emacsVersion} /usr/local/bin/emacsclient-${emacsVersion}
            lpReturn
        fi
        EH_problem "Missing /usr/local/bin/emacsclient and no emacsclient-${emacsVersion} either."
        EH_problem "Run -i srcBinInstall ${srcPkgSelector} first."
        lpReturn 101
    fi

    local emacsClientFullVersion=$( /usr/local/bin/emacsclient --version | cut -d ' ' -f 2 )
    local emacsClientVersion=$( /usr/local/bin/emacsclient --version | cut -d ' ' -f 2 | cut -d '.' -f 1 )

    opDo FN_fileSymlinkUpdate ${emacsProg}  /usr/local/bin/emacs-${emacsVersion}

    opDo FN_fileSymlinkRemoveIfThere /usr/local/bin/emacs

    if [ -z "${emacsClientFullVersion}" ] ; then
        EH_problem "Missing /usr/local/bin/emacsclient"
        EH_problem "You should reinstall emacs-${emacsVersion} and re-run -i postInstall"
        lpReturn
    fi       
    
    if [ "${emacsClientVersion}" == "${emacsVersion}" ] ; then
        opDo mv /usr/local/bin/emacsclient  /usr/local/bin/emacsclient-${emacsClientFullVersion}
        FN_fileSymlinkUpdate /usr/local/bin/emacsclient-${emacsClientFullVersion} /usr/local/bin/emacsclient-${emacsClientVersion}
    else
        EH_problem "emacsclient version does not match specified emacsVersion=${emacsVersion}"
    fi

    opDo ls -l /usr/local/bin/emacs-${emacsVersion} /usr/local/bin/emacsclient-${emacsClientVersion} 
}

function vis_installedVerify {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
Verify if specified emacs has been installed.
_EOF_
                       }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""
    local retVal=0

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized
    
    opDo vis_srcPkgSpecPrep ${srcPkgSelector}     

    opDo installedVerify
    retVal=$?

    lpReturn ${retVal}    
}



function installedVerify {     
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
                       }

    local emacsVersion=$( emacsVersionOfSelector )   # emacsNN -> NN ; emacsNext -> from configure.ac

    # <2026-09-07> removed: local emacsProg=$( echo /usr/local/bin/emacs-${emacsVersion}.* )
    # It was never used, and on no match "echo <glob>" yields the literal pattern anyway.

    local retVal=0

    if [ ! -f /usr/local/bin/emacs-${emacsVersion} ] ; then
        retVal=101
    fi

    if [ ! -f /usr/local/bin/emacsclient-${emacsVersion} ] ; then
        retVal=101
    fi

    if [ ${retVal} == 0 ] ; then
        opDo ls -l /usr/local/bin/emacs-${emacsVersion} /usr/local/bin/emacsclient-${emacsVersion}

        local nativeCompAvailable=$( /usr/local/bin/emacs-${emacsVersion} -Q --batch --eval '(message "%s" (native-comp-available-p))' 2>&1 )
        ANT_raw "native-comp-available-p: ${nativeCompAvailable}"
    else
        ANT_raw "/usr/local/bin/emacs-${emacsVersion} has not been installed"
    fi

    lpReturn  ${retVal}
}


_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  *Cmnds*          :: /Full Build -- setup, obtain, build, install/ [[elisp:(org-cycle)][| ]]
_CommentEnd_



_CommentBegin_
*  [[elisp:(org-cycle)][| ]] [[elisp:(org-show-subtree)][|=]] [[elisp:(show-children 10)][|V]] [[elisp:(blee:ppmm:org-mode-toggle)][|N]] [[elisp:(bx:orgm:indirectBufOther)][|>]] [[elisp:(bx:orgm:indirectBufMain)][|I]] [[elisp:(beginning-of-buffer)][|^]] [[elisp:(org-top-overview)][|O]] [[elisp:(progn (org-shifttab) (org-content))][|C]] [[elisp:(delete-other-windows)][|1]] || Cmnd      ::  vis_srcFullBuild    [[elisp:(org-cycle)][| ]]
_CommentEnd_

function vis_srcFullBuild {    
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }

    EH_assert [[ $# -lt 2 ]]
    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    opDo emacsVerCanonicalized

    opDo vis_srcPkgSpecPrep ${srcPkgSelector}

    if installedVerify ; then
        if [ "${G_forceMode}" == "force" ] ; then
            ANT_raw "Re-Building:: Emacs ${srcPkgSelector} is installed but forceMode is specified"
        else
            ANT_raw "Skipping Build:: Emacs ${srcPkgSelector} is installed and forceMode is not specified"
            lpReturn 0
        fi
    fi
    
    opDoAfterPause vis_srcEnvSetup ${srcPkgSelector}

    opDoAfterPause vis_srcPkgObtain ${srcPkgSelector}

    opDoAfterPause vis_srcBuild ${srcPkgSelector}

    opDoAfterPause vis_srcBinInstall ${srcPkgSelector}

    opDoAfterPause vis_postInstall ${srcPkgSelector}
}

function vis_setAsDefault {
    G_funcEntry
    function describeF {  G_funcEntryShow; cat  << _EOF_
_EOF_
    }

    EH_assert [[ $# -lt 2 ]]

    local srcPkgSelector=""

    if [ $# -eq 0 ] ; then
        srcPkgSelector="latest"
    else
        srcPkgSelector="$1"
    fi

    lpDo emacsVerCanonicalized

    lpDo vis_srcPkgSpecPrep ${srcPkgSelector}

    local emacsCmndPath=$(which ${srcPkgName})
    local emacsCmndEndPath=$(readlink -f ${emacsCmndPath})

    if [ ! -f "${emacsCmndEndPath}" ] ; then
        EH_problem "Missing ${emacsCmndEndPath}"
        return 101
    fi

    # The emacsclient of this same build: postInstall renamed it emacsclient-<fullVer>, beside
    # emacs-<fullVer>. Not bleeclient emacsClientMatchingSet: that one takes the version from
    # the running Emacs server, and with none (a fresh install, a container) it took the parent
    # program and linked emacsclient to /usr/bin/xfce4-terminal or /usr/bin/bash.
    local emacsClientEndPath=$(dirname ${emacsCmndEndPath})/$(basename ${emacsCmndEndPath} | sed -e 's/^emacs-/emacsclient-/')

    if [ ! -f "${emacsClientEndPath}" ] ; then
        EH_problem "Missing ${emacsClientEndPath}"
        return 101
    fi

    vis_setAsDefaultSudo ${emacsCmndEndPath} ${emacsClientEndPath}
}

function vis_setAsDefaultSudo {
    G_funcEntry
    function describeF {  cat  << _EOF_
Make /usr/local/bin/emacs and /usr/local/bin/emacsclient point to the given emacs and emacsclient.
_EOF_
  }
    EH_assert [[ $# -eq 2 ]]
    local emacsCmndEndPath="$1"
    local emacsClientEndPath="$2"

    if vis_reRunAsRoot ${G_thisFunc} $@ ; then lpReturn ${globalReRunRetVal}; fi;
    lpDo FN_fileSymlinkRemoveIfThere /usr/local/bin/emacs
    lpDo FN_fileSymlinkUpdate ${emacsCmndEndPath} /usr/local/bin/emacs
    lpDo FN_fileSymlinkRemoveIfThere /usr/local/bin/emacsclient
    lpDo FN_fileSymlinkUpdate ${emacsClientEndPath} /usr/local/bin/emacsclient
}



_CommentBegin_
*  [[elisp:(beginning-of-buffer)][Top]] ################ [[elisp:(delete-other-windows)][(1)]]  *End Of Editable Text*
_CommentEnd_

####+BEGIN: bx:dblock:bash:end-of-file :type "basic"
_CommentBegin_
*  [[elisp:(org-cycle)][| ]]  [BACS]        ::  /[dblock] -- End-Of-File Controls/ [[elisp:(org-cycle)][| ]]
_CommentEnd_
#+STARTUP: showall
#local variables:
#major-mode: sh-mode
#fill-column: 90
# end:
####+END:
