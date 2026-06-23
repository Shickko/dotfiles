PARSED_ARGS=$(getopt --options h:,m:,M,n,s --longoptions help:,topbar-toggle,memo:,mpv,nighttime: -- "$@")
FUNC_ARG=$2

function func_bswitch
{
  #PARAMETERS:
  #   $ bashctl -s
  #   $ bashctl -s top [optional]
  #   currently none due to the fact that
  #   i am using single bar at the moment
  local OPT_BAR=NONE
  case $FUNC_ARG in
    "top") OPT_BAR=stack_main;;
    *) OPT_BAR=stack_main;;
  esac
  if [[ $OPT_BAR == "NONE" ]]; then
    echo "[ICKO] Undefined Bar Position -> Skipping"
    exit -1
  fi
  if [[ `eww active-windows | grep $OPT_BAR | cut -d ':' -f 1` == $OPT_BAR ]]; then
    eww close $OPT_BAR
  else
    eww open $OPT_BAR
  fi

  unset FUNC_ARG
  unset OPT_BAR
}

function func_memo
{ 
  #PARAMETERS:
  #   $ bashctl -m "{TEXT}"
  local MEMO_DIR=~/Documents
  echo $FUNC_ARG >> $MEMO_DIR/memo.txt

  unset FUNC_ARG
  unset MEMO_DIR
}

function func_brightness
{
  #PARAMETERS:
  #   $ bashctl -n {STATE}
  #   STATE = 0 ? BRIGHTNESS  = 100.0%
  #   STATE = 1 ? BRIGHTNESS ~= 24.10%
  local BRIGHTNESS_DEFAULT=65278
  local BRIGHTNESS_NIGHT=15738
  if [[ $FUNC_ARG == '0' ]]; then
    brightnessctl s $BRIGHTNESS_DEFAULT
  elif [[ $FUNC_ARG == '1' ]]; then
    brightnessctl s $BRIGHTNESS_NIGHT
  fi

  unset BRIGHTNESS_DEFAULT
  unset BRIGHTNESS_NIGHT
  unset FUNC_ARG
}

function func_mpv_stream
{
  #PARAMETERS:
  #   $ bashctl -M {DIR} {VOL} //specified source,  speficied volume
  #   $ bashctl -M d {VOL}     //default source,    specified volume
  #   $ bashctl -M             //default source,    default volume
  local STREAM_DIR="http://shicko.org:8000"
  local STREAM_VOL=75
  local VOL_ARG=$1
  if [[ $VOL_ARG != '' ]]; then
    STREAM_VOL=$VOL_ARG
  fi
  if [[ $FUNC_ARG == "d" ]]; then
    mpv $STREAM_DIR --volume=$STREAM_VOL
  elif [[ $FUNC_ARG != "" ]]; then
    STREAM_DIR=$FUNC_ARG
    mpv $STREAM_DIR --volume=$STREAM_VOL
  else
    mpv $STREAM_DIR --volume=$STREAM_VOL
  fi
  unset STREAM_VOL
  unset STREAM_DIR
  unset FUNC_ARG
  unset VOL_ARG
}

case $1 in
  -s | --topbar-toggle)
    func_bswitch
    ;;
  -m | --memo)
    func_memo
    ;;
  -n | --nighttime)
    func_brightness
    ;;
  -M | --mpv)
    func_mpv_stream "$3"
    ;;
esac

