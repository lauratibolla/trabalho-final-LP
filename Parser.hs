{-# OPTIONS_GHC -w #-}
module Parser where
import Lexer
import qualified Data.Array as Happy_Data_Array
import qualified Data.Bits as Bits
import Control.Applicative(Applicative(..))
import Control.Monad (ap)

-- parser by Happy Version 1.20.1.1

data HappyAbsSyn t4 t5 t6 t7 t8 t9 t10 t11 t12 t13 t14 t15 t16 t17
	= HappyTerminal (Token)
	| HappyErrorToken Prelude.Int
	| HappyAbsSyn4 t4
	| HappyAbsSyn5 t5
	| HappyAbsSyn6 t6
	| HappyAbsSyn7 t7
	| HappyAbsSyn8 t8
	| HappyAbsSyn9 t9
	| HappyAbsSyn10 t10
	| HappyAbsSyn11 t11
	| HappyAbsSyn12 t12
	| HappyAbsSyn13 t13
	| HappyAbsSyn14 t14
	| HappyAbsSyn15 t15
	| HappyAbsSyn16 t16
	| HappyAbsSyn17 t17

happyExpList :: Happy_Data_Array.Array Prelude.Int Prelude.Int
happyExpList = Happy_Data_Array.listArray (0,253) ([0,17438,25106,0,0,16,0,4,0,0,0,0,0,512,0,0,256,0,0,0,0,0,14432,0,0,128,0,0,0,0,0,30,512,0,0,4096,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1054,25088,0,17438,25106,0,4,0,0,17438,25106,0,1054,25088,0,1054,25088,0,0,0,0,0,0,0,0,3072,0,0,8,0,32768,0,0,0,0,0,2,0,0,0,4096,0,1054,25088,0,1054,25088,0,1054,25088,0,1054,25088,0,1054,25088,0,1054,25088,0,1054,25088,0,1054,25088,0,0,64,0,0,896,0,256,0,0,0,0,0,96,0,0,96,0,0,96,0,0,128,0,0,128,0,0,0,0,0,0,0,0,17438,25106,0,17438,25106,0,0,0,0,17438,25106,0,0,2048,0,0,1024,0,0,4,0,0,1,0,0,32,0,0,0,0,0,0,0,0,896,0,0,32,0,0,3072,0,17438,25106,0,17438,25106,0,17438,25106,0,0,0,0,17438,25106,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,896,0,0,896,0,0,0,0,0,2048,0,0,1024,0,0,0,0,0,896,0,0,0,0
	])

{-# NOINLINE happyExpListPerState #-}
happyExpListPerState st =
    token_strs_expected
  where token_strs = ["error","%dummy","%start_parser","Exp","OrExp","AndExp","CmpExp","AddExp","MulExp","UnExp","AppExp","PostExp","Atom","ExpList","AType","Type","TypeList","num","var","true","false","'+'","'-'","'*'","'&&'","'||'","not","'=='","'<'","'>'","if","then","else","let","in","'='","lam","'->'","':'","Int","Bool","'('","')'","','","'.'","fst","snd","%eof"]
        bit_start = st Prelude.* 48
        bit_end = (st Prelude.+ 1) Prelude.* 48
        read_bit = readArrayBit happyExpList
        bits = Prelude.map read_bit [bit_start..bit_end Prelude.- 1]
        bits_indexed = Prelude.zip bits [0..47]
        token_strs_expected = Prelude.concatMap f bits_indexed
        f (Prelude.False, _) = []
        f (Prelude.True, nr) = [token_strs Prelude.!! nr]

action_0 (18) = happyShift action_13
action_0 (19) = happyShift action_14
action_0 (20) = happyShift action_15
action_0 (21) = happyShift action_16
action_0 (27) = happyShift action_17
action_0 (31) = happyShift action_18
action_0 (34) = happyShift action_19
action_0 (37) = happyShift action_2
action_0 (42) = happyShift action_20
action_0 (46) = happyShift action_21
action_0 (47) = happyShift action_22
action_0 (4) = happyGoto action_3
action_0 (5) = happyGoto action_4
action_0 (6) = happyGoto action_5
action_0 (7) = happyGoto action_6
action_0 (8) = happyGoto action_7
action_0 (9) = happyGoto action_8
action_0 (10) = happyGoto action_9
action_0 (11) = happyGoto action_10
action_0 (12) = happyGoto action_11
action_0 (13) = happyGoto action_12
action_0 _ = happyFail (happyExpListPerState 0)

action_1 (37) = happyShift action_2
action_1 _ = happyFail (happyExpListPerState 1)

action_2 (19) = happyShift action_39
action_2 _ = happyFail (happyExpListPerState 2)

action_3 (48) = happyAccept
action_3 _ = happyFail (happyExpListPerState 3)

action_4 (26) = happyShift action_38
action_4 _ = happyReduce_4

action_5 (25) = happyShift action_37
action_5 _ = happyReduce_6

action_6 _ = happyReduce_8

action_7 (22) = happyShift action_32
action_7 (23) = happyShift action_33
action_7 (28) = happyShift action_34
action_7 (29) = happyShift action_35
action_7 (30) = happyShift action_36
action_7 _ = happyReduce_12

action_8 (24) = happyShift action_31
action_8 _ = happyReduce_15

action_9 _ = happyReduce_17

action_10 (18) = happyShift action_13
action_10 (19) = happyShift action_14
action_10 (20) = happyShift action_15
action_10 (21) = happyShift action_16
action_10 (42) = happyShift action_20
action_10 (12) = happyGoto action_30
action_10 (13) = happyGoto action_12
action_10 _ = happyReduce_21

action_11 (45) = happyShift action_29
action_11 _ = happyReduce_23

action_12 _ = happyReduce_25

action_13 _ = happyReduce_26

action_14 _ = happyReduce_29

action_15 _ = happyReduce_27

action_16 _ = happyReduce_28

action_17 (18) = happyShift action_13
action_17 (19) = happyShift action_14
action_17 (20) = happyShift action_15
action_17 (21) = happyShift action_16
action_17 (27) = happyShift action_17
action_17 (42) = happyShift action_20
action_17 (46) = happyShift action_21
action_17 (47) = happyShift action_22
action_17 (10) = happyGoto action_28
action_17 (11) = happyGoto action_10
action_17 (12) = happyGoto action_11
action_17 (13) = happyGoto action_12
action_17 _ = happyFail (happyExpListPerState 17)

action_18 (18) = happyShift action_13
action_18 (19) = happyShift action_14
action_18 (20) = happyShift action_15
action_18 (21) = happyShift action_16
action_18 (27) = happyShift action_17
action_18 (31) = happyShift action_18
action_18 (34) = happyShift action_19
action_18 (37) = happyShift action_2
action_18 (42) = happyShift action_20
action_18 (46) = happyShift action_21
action_18 (47) = happyShift action_22
action_18 (4) = happyGoto action_27
action_18 (5) = happyGoto action_4
action_18 (6) = happyGoto action_5
action_18 (7) = happyGoto action_6
action_18 (8) = happyGoto action_7
action_18 (9) = happyGoto action_8
action_18 (10) = happyGoto action_9
action_18 (11) = happyGoto action_10
action_18 (12) = happyGoto action_11
action_18 (13) = happyGoto action_12
action_18 _ = happyFail (happyExpListPerState 18)

action_19 (19) = happyShift action_26
action_19 _ = happyFail (happyExpListPerState 19)

action_20 (18) = happyShift action_13
action_20 (19) = happyShift action_14
action_20 (20) = happyShift action_15
action_20 (21) = happyShift action_16
action_20 (27) = happyShift action_17
action_20 (31) = happyShift action_18
action_20 (34) = happyShift action_19
action_20 (37) = happyShift action_2
action_20 (42) = happyShift action_20
action_20 (46) = happyShift action_21
action_20 (47) = happyShift action_22
action_20 (4) = happyGoto action_25
action_20 (5) = happyGoto action_4
action_20 (6) = happyGoto action_5
action_20 (7) = happyGoto action_6
action_20 (8) = happyGoto action_7
action_20 (9) = happyGoto action_8
action_20 (10) = happyGoto action_9
action_20 (11) = happyGoto action_10
action_20 (12) = happyGoto action_11
action_20 (13) = happyGoto action_12
action_20 _ = happyFail (happyExpListPerState 20)

action_21 (18) = happyShift action_13
action_21 (19) = happyShift action_14
action_21 (20) = happyShift action_15
action_21 (21) = happyShift action_16
action_21 (27) = happyShift action_17
action_21 (42) = happyShift action_20
action_21 (46) = happyShift action_21
action_21 (47) = happyShift action_22
action_21 (10) = happyGoto action_24
action_21 (11) = happyGoto action_10
action_21 (12) = happyGoto action_11
action_21 (13) = happyGoto action_12
action_21 _ = happyFail (happyExpListPerState 21)

action_22 (18) = happyShift action_13
action_22 (19) = happyShift action_14
action_22 (20) = happyShift action_15
action_22 (21) = happyShift action_16
action_22 (27) = happyShift action_17
action_22 (42) = happyShift action_20
action_22 (46) = happyShift action_21
action_22 (47) = happyShift action_22
action_22 (10) = happyGoto action_23
action_22 (11) = happyGoto action_10
action_22 (12) = happyGoto action_11
action_22 (13) = happyGoto action_12
action_22 _ = happyFail (happyExpListPerState 22)

action_23 _ = happyReduce_20

action_24 _ = happyReduce_19

action_25 (43) = happyShift action_52
action_25 (44) = happyShift action_53
action_25 _ = happyFail (happyExpListPerState 25)

action_26 (36) = happyShift action_51
action_26 _ = happyFail (happyExpListPerState 26)

action_27 (32) = happyShift action_50
action_27 _ = happyFail (happyExpListPerState 27)

action_28 _ = happyReduce_18

action_29 (18) = happyShift action_49
action_29 _ = happyFail (happyExpListPerState 29)

action_30 (45) = happyShift action_29
action_30 _ = happyReduce_22

action_31 (18) = happyShift action_13
action_31 (19) = happyShift action_14
action_31 (20) = happyShift action_15
action_31 (21) = happyShift action_16
action_31 (27) = happyShift action_17
action_31 (42) = happyShift action_20
action_31 (46) = happyShift action_21
action_31 (47) = happyShift action_22
action_31 (10) = happyGoto action_48
action_31 (11) = happyGoto action_10
action_31 (12) = happyGoto action_11
action_31 (13) = happyGoto action_12
action_31 _ = happyFail (happyExpListPerState 31)

action_32 (18) = happyShift action_13
action_32 (19) = happyShift action_14
action_32 (20) = happyShift action_15
action_32 (21) = happyShift action_16
action_32 (27) = happyShift action_17
action_32 (42) = happyShift action_20
action_32 (46) = happyShift action_21
action_32 (47) = happyShift action_22
action_32 (9) = happyGoto action_47
action_32 (10) = happyGoto action_9
action_32 (11) = happyGoto action_10
action_32 (12) = happyGoto action_11
action_32 (13) = happyGoto action_12
action_32 _ = happyFail (happyExpListPerState 32)

action_33 (18) = happyShift action_13
action_33 (19) = happyShift action_14
action_33 (20) = happyShift action_15
action_33 (21) = happyShift action_16
action_33 (27) = happyShift action_17
action_33 (42) = happyShift action_20
action_33 (46) = happyShift action_21
action_33 (47) = happyShift action_22
action_33 (9) = happyGoto action_46
action_33 (10) = happyGoto action_9
action_33 (11) = happyGoto action_10
action_33 (12) = happyGoto action_11
action_33 (13) = happyGoto action_12
action_33 _ = happyFail (happyExpListPerState 33)

action_34 (18) = happyShift action_13
action_34 (19) = happyShift action_14
action_34 (20) = happyShift action_15
action_34 (21) = happyShift action_16
action_34 (27) = happyShift action_17
action_34 (42) = happyShift action_20
action_34 (46) = happyShift action_21
action_34 (47) = happyShift action_22
action_34 (8) = happyGoto action_45
action_34 (9) = happyGoto action_8
action_34 (10) = happyGoto action_9
action_34 (11) = happyGoto action_10
action_34 (12) = happyGoto action_11
action_34 (13) = happyGoto action_12
action_34 _ = happyFail (happyExpListPerState 34)

action_35 (18) = happyShift action_13
action_35 (19) = happyShift action_14
action_35 (20) = happyShift action_15
action_35 (21) = happyShift action_16
action_35 (27) = happyShift action_17
action_35 (42) = happyShift action_20
action_35 (46) = happyShift action_21
action_35 (47) = happyShift action_22
action_35 (8) = happyGoto action_44
action_35 (9) = happyGoto action_8
action_35 (10) = happyGoto action_9
action_35 (11) = happyGoto action_10
action_35 (12) = happyGoto action_11
action_35 (13) = happyGoto action_12
action_35 _ = happyFail (happyExpListPerState 35)

action_36 (18) = happyShift action_13
action_36 (19) = happyShift action_14
action_36 (20) = happyShift action_15
action_36 (21) = happyShift action_16
action_36 (27) = happyShift action_17
action_36 (42) = happyShift action_20
action_36 (46) = happyShift action_21
action_36 (47) = happyShift action_22
action_36 (8) = happyGoto action_43
action_36 (9) = happyGoto action_8
action_36 (10) = happyGoto action_9
action_36 (11) = happyGoto action_10
action_36 (12) = happyGoto action_11
action_36 (13) = happyGoto action_12
action_36 _ = happyFail (happyExpListPerState 36)

action_37 (18) = happyShift action_13
action_37 (19) = happyShift action_14
action_37 (20) = happyShift action_15
action_37 (21) = happyShift action_16
action_37 (27) = happyShift action_17
action_37 (42) = happyShift action_20
action_37 (46) = happyShift action_21
action_37 (47) = happyShift action_22
action_37 (7) = happyGoto action_42
action_37 (8) = happyGoto action_7
action_37 (9) = happyGoto action_8
action_37 (10) = happyGoto action_9
action_37 (11) = happyGoto action_10
action_37 (12) = happyGoto action_11
action_37 (13) = happyGoto action_12
action_37 _ = happyFail (happyExpListPerState 37)

action_38 (18) = happyShift action_13
action_38 (19) = happyShift action_14
action_38 (20) = happyShift action_15
action_38 (21) = happyShift action_16
action_38 (27) = happyShift action_17
action_38 (42) = happyShift action_20
action_38 (46) = happyShift action_21
action_38 (47) = happyShift action_22
action_38 (6) = happyGoto action_41
action_38 (7) = happyGoto action_6
action_38 (8) = happyGoto action_7
action_38 (9) = happyGoto action_8
action_38 (10) = happyGoto action_9
action_38 (11) = happyGoto action_10
action_38 (12) = happyGoto action_11
action_38 (13) = happyGoto action_12
action_38 _ = happyFail (happyExpListPerState 38)

action_39 (39) = happyShift action_40
action_39 _ = happyFail (happyExpListPerState 39)

action_40 (40) = happyShift action_59
action_40 (41) = happyShift action_60
action_40 (42) = happyShift action_61
action_40 (15) = happyGoto action_58
action_40 _ = happyFail (happyExpListPerState 40)

action_41 (25) = happyShift action_37
action_41 _ = happyReduce_5

action_42 _ = happyReduce_7

action_43 (22) = happyShift action_32
action_43 (23) = happyShift action_33
action_43 _ = happyReduce_11

action_44 (22) = happyShift action_32
action_44 (23) = happyShift action_33
action_44 _ = happyReduce_10

action_45 (22) = happyShift action_32
action_45 (23) = happyShift action_33
action_45 _ = happyReduce_9

action_46 (24) = happyShift action_31
action_46 _ = happyReduce_14

action_47 (24) = happyShift action_31
action_47 _ = happyReduce_13

action_48 _ = happyReduce_16

action_49 _ = happyReduce_24

action_50 (18) = happyShift action_13
action_50 (19) = happyShift action_14
action_50 (20) = happyShift action_15
action_50 (21) = happyShift action_16
action_50 (27) = happyShift action_17
action_50 (31) = happyShift action_18
action_50 (34) = happyShift action_19
action_50 (37) = happyShift action_2
action_50 (42) = happyShift action_20
action_50 (46) = happyShift action_21
action_50 (47) = happyShift action_22
action_50 (4) = happyGoto action_57
action_50 (5) = happyGoto action_4
action_50 (6) = happyGoto action_5
action_50 (7) = happyGoto action_6
action_50 (8) = happyGoto action_7
action_50 (9) = happyGoto action_8
action_50 (10) = happyGoto action_9
action_50 (11) = happyGoto action_10
action_50 (12) = happyGoto action_11
action_50 (13) = happyGoto action_12
action_50 _ = happyFail (happyExpListPerState 50)

action_51 (18) = happyShift action_13
action_51 (19) = happyShift action_14
action_51 (20) = happyShift action_15
action_51 (21) = happyShift action_16
action_51 (27) = happyShift action_17
action_51 (31) = happyShift action_18
action_51 (34) = happyShift action_19
action_51 (37) = happyShift action_2
action_51 (42) = happyShift action_20
action_51 (46) = happyShift action_21
action_51 (47) = happyShift action_22
action_51 (4) = happyGoto action_56
action_51 (5) = happyGoto action_4
action_51 (6) = happyGoto action_5
action_51 (7) = happyGoto action_6
action_51 (8) = happyGoto action_7
action_51 (9) = happyGoto action_8
action_51 (10) = happyGoto action_9
action_51 (11) = happyGoto action_10
action_51 (12) = happyGoto action_11
action_51 (13) = happyGoto action_12
action_51 _ = happyFail (happyExpListPerState 51)

action_52 _ = happyReduce_30

action_53 (18) = happyShift action_13
action_53 (19) = happyShift action_14
action_53 (20) = happyShift action_15
action_53 (21) = happyShift action_16
action_53 (27) = happyShift action_17
action_53 (31) = happyShift action_18
action_53 (34) = happyShift action_19
action_53 (37) = happyShift action_2
action_53 (42) = happyShift action_20
action_53 (46) = happyShift action_21
action_53 (47) = happyShift action_22
action_53 (4) = happyGoto action_54
action_53 (5) = happyGoto action_4
action_53 (6) = happyGoto action_5
action_53 (7) = happyGoto action_6
action_53 (8) = happyGoto action_7
action_53 (9) = happyGoto action_8
action_53 (10) = happyGoto action_9
action_53 (11) = happyGoto action_10
action_53 (12) = happyGoto action_11
action_53 (13) = happyGoto action_12
action_53 (14) = happyGoto action_55
action_53 _ = happyFail (happyExpListPerState 53)

action_54 (44) = happyShift action_68
action_54 _ = happyReduce_32

action_55 (43) = happyShift action_67
action_55 _ = happyFail (happyExpListPerState 55)

action_56 (35) = happyShift action_66
action_56 _ = happyFail (happyExpListPerState 56)

action_57 (33) = happyShift action_65
action_57 _ = happyFail (happyExpListPerState 57)

action_58 (38) = happyShift action_64
action_58 _ = happyFail (happyExpListPerState 58)

action_59 _ = happyReduce_34

action_60 _ = happyReduce_35

action_61 (40) = happyShift action_59
action_61 (41) = happyShift action_60
action_61 (42) = happyShift action_61
action_61 (15) = happyGoto action_62
action_61 (16) = happyGoto action_63
action_61 _ = happyFail (happyExpListPerState 61)

action_62 (38) = happyShift action_75
action_62 _ = happyReduce_38

action_63 (43) = happyShift action_73
action_63 (44) = happyShift action_74
action_63 _ = happyFail (happyExpListPerState 63)

action_64 (18) = happyShift action_13
action_64 (19) = happyShift action_14
action_64 (20) = happyShift action_15
action_64 (21) = happyShift action_16
action_64 (27) = happyShift action_17
action_64 (31) = happyShift action_18
action_64 (34) = happyShift action_19
action_64 (37) = happyShift action_2
action_64 (42) = happyShift action_20
action_64 (46) = happyShift action_21
action_64 (47) = happyShift action_22
action_64 (4) = happyGoto action_72
action_64 (5) = happyGoto action_4
action_64 (6) = happyGoto action_5
action_64 (7) = happyGoto action_6
action_64 (8) = happyGoto action_7
action_64 (9) = happyGoto action_8
action_64 (10) = happyGoto action_9
action_64 (11) = happyGoto action_10
action_64 (12) = happyGoto action_11
action_64 (13) = happyGoto action_12
action_64 _ = happyFail (happyExpListPerState 64)

action_65 (18) = happyShift action_13
action_65 (19) = happyShift action_14
action_65 (20) = happyShift action_15
action_65 (21) = happyShift action_16
action_65 (27) = happyShift action_17
action_65 (31) = happyShift action_18
action_65 (34) = happyShift action_19
action_65 (37) = happyShift action_2
action_65 (42) = happyShift action_20
action_65 (46) = happyShift action_21
action_65 (47) = happyShift action_22
action_65 (4) = happyGoto action_71
action_65 (5) = happyGoto action_4
action_65 (6) = happyGoto action_5
action_65 (7) = happyGoto action_6
action_65 (8) = happyGoto action_7
action_65 (9) = happyGoto action_8
action_65 (10) = happyGoto action_9
action_65 (11) = happyGoto action_10
action_65 (12) = happyGoto action_11
action_65 (13) = happyGoto action_12
action_65 _ = happyFail (happyExpListPerState 65)

action_66 (18) = happyShift action_13
action_66 (19) = happyShift action_14
action_66 (20) = happyShift action_15
action_66 (21) = happyShift action_16
action_66 (27) = happyShift action_17
action_66 (31) = happyShift action_18
action_66 (34) = happyShift action_19
action_66 (37) = happyShift action_2
action_66 (42) = happyShift action_20
action_66 (46) = happyShift action_21
action_66 (47) = happyShift action_22
action_66 (4) = happyGoto action_70
action_66 (5) = happyGoto action_4
action_66 (6) = happyGoto action_5
action_66 (7) = happyGoto action_6
action_66 (8) = happyGoto action_7
action_66 (9) = happyGoto action_8
action_66 (10) = happyGoto action_9
action_66 (11) = happyGoto action_10
action_66 (12) = happyGoto action_11
action_66 (13) = happyGoto action_12
action_66 _ = happyFail (happyExpListPerState 66)

action_67 _ = happyReduce_31

action_68 (18) = happyShift action_13
action_68 (19) = happyShift action_14
action_68 (20) = happyShift action_15
action_68 (21) = happyShift action_16
action_68 (27) = happyShift action_17
action_68 (31) = happyShift action_18
action_68 (34) = happyShift action_19
action_68 (37) = happyShift action_2
action_68 (42) = happyShift action_20
action_68 (46) = happyShift action_21
action_68 (47) = happyShift action_22
action_68 (4) = happyGoto action_54
action_68 (5) = happyGoto action_4
action_68 (6) = happyGoto action_5
action_68 (7) = happyGoto action_6
action_68 (8) = happyGoto action_7
action_68 (9) = happyGoto action_8
action_68 (10) = happyGoto action_9
action_68 (11) = happyGoto action_10
action_68 (12) = happyGoto action_11
action_68 (13) = happyGoto action_12
action_68 (14) = happyGoto action_69
action_68 _ = happyFail (happyExpListPerState 68)

action_69 _ = happyReduce_33

action_70 _ = happyReduce_3

action_71 _ = happyReduce_2

action_72 _ = happyReduce_1

action_73 _ = happyReduce_36

action_74 (40) = happyShift action_59
action_74 (41) = happyShift action_60
action_74 (42) = happyShift action_61
action_74 (15) = happyGoto action_62
action_74 (16) = happyGoto action_77
action_74 (17) = happyGoto action_78
action_74 _ = happyFail (happyExpListPerState 74)

action_75 (40) = happyShift action_59
action_75 (41) = happyShift action_60
action_75 (42) = happyShift action_61
action_75 (15) = happyGoto action_62
action_75 (16) = happyGoto action_76
action_75 _ = happyFail (happyExpListPerState 75)

action_76 _ = happyReduce_39

action_77 (44) = happyShift action_80
action_77 _ = happyReduce_40

action_78 (43) = happyShift action_79
action_78 _ = happyFail (happyExpListPerState 78)

action_79 _ = happyReduce_37

action_80 (40) = happyShift action_59
action_80 (41) = happyShift action_60
action_80 (42) = happyShift action_61
action_80 (15) = happyGoto action_62
action_80 (16) = happyGoto action_77
action_80 (17) = happyGoto action_81
action_80 _ = happyFail (happyExpListPerState 80)

action_81 _ = happyReduce_41

happyReduce_1 = happyReduce 6 4 happyReduction_1
happyReduction_1 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn15  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TokVar happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Lam happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_2 = happyReduce 6 4 happyReduction_2
happyReduction_2 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (If happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_3 = happyReduce 6 4 happyReduction_3
happyReduction_3 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TokVar happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Let happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_4 = happySpecReduce_1  4 happyReduction_4
happyReduction_4 (HappyAbsSyn5  happy_var_1)
	 =  HappyAbsSyn4
		 (happy_var_1
	)
happyReduction_4 _  = notHappyAtAll 

happyReduce_5 = happySpecReduce_3  5 happyReduction_5
happyReduction_5 (HappyAbsSyn6  happy_var_3)
	_
	(HappyAbsSyn5  happy_var_1)
	 =  HappyAbsSyn5
		 (Or happy_var_1 happy_var_3
	)
happyReduction_5 _ _ _  = notHappyAtAll 

happyReduce_6 = happySpecReduce_1  5 happyReduction_6
happyReduction_6 (HappyAbsSyn6  happy_var_1)
	 =  HappyAbsSyn5
		 (happy_var_1
	)
happyReduction_6 _  = notHappyAtAll 

happyReduce_7 = happySpecReduce_3  6 happyReduction_7
happyReduction_7 (HappyAbsSyn7  happy_var_3)
	_
	(HappyAbsSyn6  happy_var_1)
	 =  HappyAbsSyn6
		 (And happy_var_1 happy_var_3
	)
happyReduction_7 _ _ _  = notHappyAtAll 

happyReduce_8 = happySpecReduce_1  6 happyReduction_8
happyReduction_8 (HappyAbsSyn7  happy_var_1)
	 =  HappyAbsSyn6
		 (happy_var_1
	)
happyReduction_8 _  = notHappyAtAll 

happyReduce_9 = happySpecReduce_3  7 happyReduction_9
happyReduction_9 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn7
		 (Equal happy_var_1 happy_var_3
	)
happyReduction_9 _ _ _  = notHappyAtAll 

happyReduce_10 = happySpecReduce_3  7 happyReduction_10
happyReduction_10 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn7
		 (Less happy_var_1 happy_var_3
	)
happyReduction_10 _ _ _  = notHappyAtAll 

happyReduce_11 = happySpecReduce_3  7 happyReduction_11
happyReduction_11 (HappyAbsSyn8  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn7
		 (Greater happy_var_1 happy_var_3
	)
happyReduction_11 _ _ _  = notHappyAtAll 

happyReduce_12 = happySpecReduce_1  7 happyReduction_12
happyReduction_12 (HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn7
		 (happy_var_1
	)
happyReduction_12 _  = notHappyAtAll 

happyReduce_13 = happySpecReduce_3  8 happyReduction_13
happyReduction_13 (HappyAbsSyn9  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (Sum happy_var_1 happy_var_3
	)
happyReduction_13 _ _ _  = notHappyAtAll 

happyReduce_14 = happySpecReduce_3  8 happyReduction_14
happyReduction_14 (HappyAbsSyn9  happy_var_3)
	_
	(HappyAbsSyn8  happy_var_1)
	 =  HappyAbsSyn8
		 (Sub happy_var_1 happy_var_3
	)
happyReduction_14 _ _ _  = notHappyAtAll 

happyReduce_15 = happySpecReduce_1  8 happyReduction_15
happyReduction_15 (HappyAbsSyn9  happy_var_1)
	 =  HappyAbsSyn8
		 (happy_var_1
	)
happyReduction_15 _  = notHappyAtAll 

happyReduce_16 = happySpecReduce_3  9 happyReduction_16
happyReduction_16 (HappyAbsSyn10  happy_var_3)
	_
	(HappyAbsSyn9  happy_var_1)
	 =  HappyAbsSyn9
		 (Mult happy_var_1 happy_var_3
	)
happyReduction_16 _ _ _  = notHappyAtAll 

happyReduce_17 = happySpecReduce_1  9 happyReduction_17
happyReduction_17 (HappyAbsSyn10  happy_var_1)
	 =  HappyAbsSyn9
		 (happy_var_1
	)
happyReduction_17 _  = notHappyAtAll 

happyReduce_18 = happySpecReduce_2  10 happyReduction_18
happyReduction_18 (HappyAbsSyn10  happy_var_2)
	_
	 =  HappyAbsSyn10
		 (Not happy_var_2
	)
happyReduction_18 _ _  = notHappyAtAll 

happyReduce_19 = happySpecReduce_2  10 happyReduction_19
happyReduction_19 (HappyAbsSyn10  happy_var_2)
	_
	 =  HappyAbsSyn10
		 (Proj happy_var_2 1
	)
happyReduction_19 _ _  = notHappyAtAll 

happyReduce_20 = happySpecReduce_2  10 happyReduction_20
happyReduction_20 (HappyAbsSyn10  happy_var_2)
	_
	 =  HappyAbsSyn10
		 (Proj happy_var_2 2
	)
happyReduction_20 _ _  = notHappyAtAll 

happyReduce_21 = happySpecReduce_1  10 happyReduction_21
happyReduction_21 (HappyAbsSyn11  happy_var_1)
	 =  HappyAbsSyn10
		 (happy_var_1
	)
happyReduction_21 _  = notHappyAtAll 

happyReduce_22 = happySpecReduce_2  11 happyReduction_22
happyReduction_22 (HappyAbsSyn12  happy_var_2)
	(HappyAbsSyn11  happy_var_1)
	 =  HappyAbsSyn11
		 (App happy_var_1 happy_var_2
	)
happyReduction_22 _ _  = notHappyAtAll 

happyReduce_23 = happySpecReduce_1  11 happyReduction_23
happyReduction_23 (HappyAbsSyn12  happy_var_1)
	 =  HappyAbsSyn11
		 (happy_var_1
	)
happyReduction_23 _  = notHappyAtAll 

happyReduce_24 = happySpecReduce_3  12 happyReduction_24
happyReduction_24 (HappyTerminal (TokNum happy_var_3))
	_
	(HappyAbsSyn12  happy_var_1)
	 =  HappyAbsSyn12
		 (Proj happy_var_1 happy_var_3
	)
happyReduction_24 _ _ _  = notHappyAtAll 

happyReduce_25 = happySpecReduce_1  12 happyReduction_25
happyReduction_25 (HappyAbsSyn13  happy_var_1)
	 =  HappyAbsSyn12
		 (happy_var_1
	)
happyReduction_25 _  = notHappyAtAll 

happyReduce_26 = happySpecReduce_1  13 happyReduction_26
happyReduction_26 (HappyTerminal (TokNum happy_var_1))
	 =  HappyAbsSyn13
		 (Num happy_var_1
	)
happyReduction_26 _  = notHappyAtAll 

happyReduce_27 = happySpecReduce_1  13 happyReduction_27
happyReduction_27 _
	 =  HappyAbsSyn13
		 (Boolean True
	)

happyReduce_28 = happySpecReduce_1  13 happyReduction_28
happyReduction_28 _
	 =  HappyAbsSyn13
		 (Boolean False
	)

happyReduce_29 = happySpecReduce_1  13 happyReduction_29
happyReduction_29 (HappyTerminal (TokVar happy_var_1))
	 =  HappyAbsSyn13
		 (Var happy_var_1
	)
happyReduction_29 _  = notHappyAtAll 

happyReduce_30 = happySpecReduce_3  13 happyReduction_30
happyReduction_30 _
	(HappyAbsSyn4  happy_var_2)
	_
	 =  HappyAbsSyn13
		 (happy_var_2
	)
happyReduction_30 _ _ _  = notHappyAtAll 

happyReduce_31 = happyReduce 5 13 happyReduction_31
happyReduction_31 (_ `HappyStk`
	(HappyAbsSyn14  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn13
		 (Tuple (happy_var_2 : happy_var_4)
	) `HappyStk` happyRest

happyReduce_32 = happySpecReduce_1  14 happyReduction_32
happyReduction_32 (HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn14
		 ([happy_var_1]
	)
happyReduction_32 _  = notHappyAtAll 

happyReduce_33 = happySpecReduce_3  14 happyReduction_33
happyReduction_33 (HappyAbsSyn14  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn14
		 (happy_var_1 : happy_var_3
	)
happyReduction_33 _ _ _  = notHappyAtAll 

happyReduce_34 = happySpecReduce_1  15 happyReduction_34
happyReduction_34 _
	 =  HappyAbsSyn15
		 (TInt
	)

happyReduce_35 = happySpecReduce_1  15 happyReduction_35
happyReduction_35 _
	 =  HappyAbsSyn15
		 (TBool
	)

happyReduce_36 = happySpecReduce_3  15 happyReduction_36
happyReduction_36 _
	(HappyAbsSyn16  happy_var_2)
	_
	 =  HappyAbsSyn15
		 (happy_var_2
	)
happyReduction_36 _ _ _  = notHappyAtAll 

happyReduce_37 = happyReduce 5 15 happyReduction_37
happyReduction_37 (_ `HappyStk`
	(HappyAbsSyn17  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn16  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn15
		 (TTuple (happy_var_2 : happy_var_4)
	) `HappyStk` happyRest

happyReduce_38 = happySpecReduce_1  16 happyReduction_38
happyReduction_38 (HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn16
		 (happy_var_1
	)
happyReduction_38 _  = notHappyAtAll 

happyReduce_39 = happySpecReduce_3  16 happyReduction_39
happyReduction_39 (HappyAbsSyn16  happy_var_3)
	_
	(HappyAbsSyn15  happy_var_1)
	 =  HappyAbsSyn16
		 (TFun happy_var_1 happy_var_3
	)
happyReduction_39 _ _ _  = notHappyAtAll 

happyReduce_40 = happySpecReduce_1  17 happyReduction_40
happyReduction_40 (HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn17
		 ([happy_var_1]
	)
happyReduction_40 _  = notHappyAtAll 

happyReduce_41 = happySpecReduce_3  17 happyReduction_41
happyReduction_41 (HappyAbsSyn17  happy_var_3)
	_
	(HappyAbsSyn16  happy_var_1)
	 =  HappyAbsSyn17
		 (happy_var_1 : happy_var_3
	)
happyReduction_41 _ _ _  = notHappyAtAll 

happyNewToken action sts stk [] =
	action 48 48 notHappyAtAll (HappyState action) sts stk []

happyNewToken action sts stk (tk:tks) =
	let cont i = action i i tk (HappyState action) sts stk tks in
	case tk of {
	TokNum happy_dollar_dollar -> cont 18;
	TokVar happy_dollar_dollar -> cont 19;
	TokTrue -> cont 20;
	TokFalse -> cont 21;
	TokSum -> cont 22;
	TokSub -> cont 23;
	TokMult -> cont 24;
	TokAnd -> cont 25;
	TokOr -> cont 26;
	TokNot -> cont 27;
	TokEq -> cont 28;
	TokLt -> cont 29;
	TokGt -> cont 30;
	TokIf -> cont 31;
	TokThen -> cont 32;
	TokElse -> cont 33;
	TokLet -> cont 34;
	TokIn -> cont 35;
	TokAssign -> cont 36;
	TokLam -> cont 37;
	TokArrow -> cont 38;
	TokColon -> cont 39;
	TokTInt -> cont 40;
	TokTBool -> cont 41;
	TokOpenPar -> cont 42;
	TokClosePar -> cont 43;
	TokComma -> cont 44;
	TokDot -> cont 45;
	TokFst -> cont 46;
	TokSnd -> cont 47;
	_ -> happyError' ((tk:tks), [])
	}

happyError_ explist 48 tk tks = happyError' (tks, explist)
happyError_ explist _ tk tks = happyError' ((tk:tks), explist)

newtype HappyIdentity a = HappyIdentity a
happyIdentity = HappyIdentity
happyRunIdentity (HappyIdentity a) = a

instance Prelude.Functor HappyIdentity where
    fmap f (HappyIdentity a) = HappyIdentity (f a)

instance Applicative HappyIdentity where
    pure  = HappyIdentity
    (<*>) = ap
instance Prelude.Monad HappyIdentity where
    return = pure
    (HappyIdentity p) >>= q = q p

happyThen :: () => HappyIdentity a -> (a -> HappyIdentity b) -> HappyIdentity b
happyThen = (Prelude.>>=)
happyReturn :: () => a -> HappyIdentity a
happyReturn = (Prelude.return)
happyThen1 m k tks = (Prelude.>>=) m (\a -> k a tks)
happyReturn1 :: () => a -> b -> HappyIdentity a
happyReturn1 = \a tks -> (Prelude.return) a
happyError' :: () => ([(Token)], [Prelude.String]) -> HappyIdentity a
happyError' = HappyIdentity Prelude.. (\(tokens, _) -> parseError tokens)
parser tks = happyRunIdentity happySomeParser where
 happySomeParser = happyThen (happyParse action_0 tks) (\x -> case x of {HappyAbsSyn4 z -> happyReturn z; _other -> notHappyAtAll })

happySeq = happyDontSeq


parseError :: [Token] -> a
parseError []    = error "Erro sintatico: fim inesperado da entrada"
parseError (t:_) = error ("Erro sintatico perto de " ++ show t)
{-# LINE 1 "templates/GenericTemplate.hs" #-}
-- $Id: GenericTemplate.hs,v 1.26 2005/01/14 14:47:22 simonmar Exp $










































data Happy_IntList = HappyCons Prelude.Int Happy_IntList








































infixr 9 `HappyStk`
data HappyStk a = HappyStk a (HappyStk a)

-----------------------------------------------------------------------------
-- starting the parse

happyParse start_state = happyNewToken start_state notHappyAtAll notHappyAtAll

-----------------------------------------------------------------------------
-- Accepting the parse

-- If the current token is ERROR_TOK, it means we've just accepted a partial
-- parse (a %partial parser).  We must ignore the saved token on the top of
-- the stack in this case.
happyAccept (1) tk st sts (_ `HappyStk` ans `HappyStk` _) =
        happyReturn1 ans
happyAccept j tk st sts (HappyStk ans _) = 
         (happyReturn1 ans)

-----------------------------------------------------------------------------
-- Arrays only: do the next action









































indexShortOffAddr arr off = arr Happy_Data_Array.! off


{-# INLINE happyLt #-}
happyLt x y = (x Prelude.< y)






readArrayBit arr bit =
    Bits.testBit (indexShortOffAddr arr (bit `Prelude.div` 16)) (bit `Prelude.mod` 16)






-----------------------------------------------------------------------------
-- HappyState data type (not arrays)



newtype HappyState b c = HappyState
        (Prelude.Int ->                    -- token number
         Prelude.Int ->                    -- token number (yes, again)
         b ->                           -- token semantic value
         HappyState b c ->              -- current state
         [HappyState b c] ->            -- state stack
         c)



-----------------------------------------------------------------------------
-- Shifting a token

happyShift new_state (1) tk st sts stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--     trace "shifting the error token" $
     new_state i i tk (HappyState (new_state)) ((st):(sts)) (stk)

happyShift new_state i tk st sts stk =
     happyNewToken new_state ((st):(sts)) ((HappyTerminal (tk))`HappyStk`stk)

-- happyReduce is specialised for the common cases.

happySpecReduce_0 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_0 nt fn j tk st@((HappyState (action))) sts stk
     = action nt j tk st ((st):(sts)) (fn `HappyStk` stk)

happySpecReduce_1 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_1 nt fn j tk _ sts@(((st@(HappyState (action))):(_))) (v1`HappyStk`stk')
     = let r = fn v1 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_2 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_2 nt fn j tk _ ((_):(sts@(((st@(HappyState (action))):(_))))) (v1`HappyStk`v2`HappyStk`stk')
     = let r = fn v1 v2 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_3 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_3 nt fn j tk _ ((_):(((_):(sts@(((st@(HappyState (action))):(_))))))) (v1`HappyStk`v2`HappyStk`v3`HappyStk`stk')
     = let r = fn v1 v2 v3 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happyReduce k i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyReduce k nt fn j tk st sts stk
     = case happyDrop (k Prelude.- ((1) :: Prelude.Int)) sts of
         sts1@(((st1@(HappyState (action))):(_))) ->
                let r = fn stk in  -- it doesn't hurt to always seq here...
                happyDoSeq r (action nt j tk st1 sts1 r)

happyMonadReduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonadReduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
          let drop_stk = happyDropStk k stk in
          happyThen1 (fn stk tk) (\r -> action nt j tk st1 sts1 (r `HappyStk` drop_stk))

happyMonad2Reduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonad2Reduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
         let drop_stk = happyDropStk k stk





             _ = nt :: Prelude.Int
             new_state = action

          in
          happyThen1 (fn stk tk) (\r -> happyNewToken new_state sts1 (r `HappyStk` drop_stk))

happyDrop (0) l = l
happyDrop n ((_):(t)) = happyDrop (n Prelude.- ((1) :: Prelude.Int)) t

happyDropStk (0) l = l
happyDropStk n (x `HappyStk` xs) = happyDropStk (n Prelude.- ((1)::Prelude.Int)) xs

-----------------------------------------------------------------------------
-- Moving to a new state after a reduction









happyGoto action j tk st = action j j tk (HappyState action)


-----------------------------------------------------------------------------
-- Error recovery (ERROR_TOK is the error token)

-- parse error if we are in recovery and we fail again
happyFail explist (1) tk old_st _ stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--      trace "failing" $ 
        happyError_ explist i tk

{-  We don't need state discarding for our restricted implementation of
    "error".  In fact, it can cause some bogus parses, so I've disabled it
    for now --SDM

-- discard a state
happyFail  ERROR_TOK tk old_st CONS(HAPPYSTATE(action),sts) 
                                                (saved_tok `HappyStk` _ `HappyStk` stk) =
--      trace ("discarding state, depth " ++ show (length stk))  $
        DO_ACTION(action,ERROR_TOK,tk,sts,(saved_tok`HappyStk`stk))
-}

-- Enter error recovery: generate an error token,
--                       save the old token and carry on.
happyFail explist i tk (HappyState (action)) sts stk =
--      trace "entering error recovery" $
        action (1) (1) tk (HappyState (action)) sts ((HappyErrorToken (i)) `HappyStk` stk)

-- Internal happy errors:

notHappyAtAll :: a
notHappyAtAll = Prelude.error "Internal Happy error\n"

-----------------------------------------------------------------------------
-- Hack to get the typechecker to accept our action functions







-----------------------------------------------------------------------------
-- Seq-ing.  If the --strict flag is given, then Happy emits 
--      happySeq = happyDoSeq
-- otherwise it emits
--      happySeq = happyDontSeq

happyDoSeq, happyDontSeq :: a -> b -> b
happyDoSeq   a b = a `Prelude.seq` b
happyDontSeq a b = b

-----------------------------------------------------------------------------
-- Don't inline any functions from the template.  GHC has a nasty habit
-- of deciding to inline happyGoto everywhere, which increases the size of
-- the generated parser quite a bit.









{-# NOINLINE happyShift #-}
{-# NOINLINE happySpecReduce_0 #-}
{-# NOINLINE happySpecReduce_1 #-}
{-# NOINLINE happySpecReduce_2 #-}
{-# NOINLINE happySpecReduce_3 #-}
{-# NOINLINE happyReduce #-}
{-# NOINLINE happyMonadReduce #-}
{-# NOINLINE happyGoto #-}
{-# NOINLINE happyFail #-}

-- end of Happy Template.
