Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819386;
	b=UGXiApd/hB0fbJeO8kDe5/TjwtWxKyP9Vb2fPTBBVtomC78FAB1NM+cTqodhFwHluWfd
	 +TVQGI7PX/kLbwxQiwFQT83Wi4gR7JwmdHsgJmn8Gagl83MImxcg1orz/6aLrbvydmSma
	 +BRnFUqOu6gonF0K15lujqsInE4CLrt4jH15F0ysehJi9hGZHcjOC2gaPkJEklg5lavMG
	 USWbiCR3M5IJAwWhIC6hKOjuEpwKd6rVWZJ50P7e2xr0RbBp1hSuOpd5oSvINMSmxcmSi
	 H1spHDV8z15eg71Ep3fvwUDCKPgMwSdziSBL67NVC+HBRcyYe8oWrZu/H97LjakCI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
	b=xjmxDBjRcZWm7TeM0SKwiM1oTR61ykncWEpn/+x2uqBLnMGOMsW6qt8ceaYQcXB0qNUf
	 kGzpEd3qMaM2JVXYvpEe4FSM2B1mwQx3japuOoRTGEwpobN9UdFlbYMSe80dYSfpxu86o
	 L2M9kmk8i4FQfsszOdU4t63ZM8E9TNMpqd3rUq+J/MxKPcqU8O8PjFBDgGLhKwPHXHHPO
	 sWPN7Uz1pqSg7ggtkU0VjdNnamn8Lvo1tjSO/Lz+FcEUkz6zhgldPX8b8VNNf8Cn0eVsQ
	 bVMehR/Fm1Cei086LUO2r7qj5w0e7LkU3Wvc9JrqYo7sQ+G7BzYAGLn4yqjH2FGywsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8KJ+CBM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262C9606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 12:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262C9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8KJ+CBM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so1243362eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 04:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819385; x=1797424185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
        b=A8KJ+CBMD3VUj6fJvm1NcmD8/NIEWfaqHfJ/4tAfyHS8Bjn0Jq/Dt1k4TMuZRPmvir
         kUjMARvqLdKqgtzAkEHMNvh9mUFQ65WufFizPq+Spenz2zxc+APooDqOn1qQW2MCsDCq
         gVkGrQDVoobtbEocnVlP4FxI7qmEuMpeaNfTxWBqNFyH9hlRVC5RH958kfqMSpjrFDLT
         9DHF73PJDBNbtB8lf/RWHLT86KsxsrsSn2vtpLu7L/NcfC7Mme5SwCAAhK7CNQT3R3R6
         4n5wwASUyR9jtJAQ/DVnyPgokTroXeBfQaRTVEieW1ZH4z6sSe5GUY65B2pM+oVzh/Js
         tHwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819385; x=1797424185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDP6bzBTMgSswo/ZjxpYtxw/cNBaQkYsq3Rc+3yrcqM=;
        b=hC+r8kNWWIuF9WPWN/AeASHhVbG/tvE93KMzSAR1SwfRjqLOGrAQ950Efr/Wj5URUy
         rjA/OXs8u12VMwa2CcvENtqjMI8zlPUprReB+jKModqCav4NYLk2RB4oK96b5QXNokrc
         ZAF2n6p47IOoA1iMBi15QpZ4v0arJnTPj/zpf8I4ivuBMJiVauf51AAKlMshvPuRV/kJ
         83I6IVJyhD7+u1Fl4h6hZp+c25757pmSrACM1eojDaynnJiAK79cmuSqrS/4NOWplTRL
         Gakoy1qbl4ieSqnO0Cyln2OyjSSoizR3tHBQYNHDiC2qtRGuRZpBoqYbubEnhy/JG9nD
         iOWw==
X-Forwarded-Encrypted: i=1; AL+hErGkyt/J1lqGmQqYzhPl97Stsa4jyw+f3q4BNl0wuv5rdr3MzQnC1ymzI1SaL1bt85x6GjNdJjLOEww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/Fz50N3ONwBdAlN910YDZKdt1t63u7E/8uz28kVkqEjceQxM
	DJStTEWWYTWZwzPiirrJvTiupdx2dMbAogZQaur3eRk0PsL1XiIMofPD
X-Gm-Gg: AZFdTZfkJOAJBt/raih4UBAXv6XOks6JI074U8brvbwlGDs/5KUqrjwuvcBPwn6yQ/J
	g20UqRAoCfmAA20GN3TPtn0u8ZmNiW4Edxvwb2Uapp/ek2/aKWg+Ilm9YxT7m0zi9JdTSRc4wDH
	o+s06tEIyH7RXXumi0BdFEcRqK4i8uCA9oQ5SzZpDOVWN/9lXhyskIWjq9lXaHfHPAjKcBUoPeQ
	admW6HFTLjb7oceb/zXUXEUoBxyokcoj4yDpJemxMtk++J6uSC8LjQDdLVbEiepVkTCBEY1wNje
	Wrd72J6Fjlx5Q197E0CvmG/6LXSR1FmJ8wpD8hj4Q6ACs7AeI0v2tV6shjEO7seLsU214Ux1Rx/
	/rn1/eDzyjF3jKQytquh93DH7s2q0sapENpT/b2Cw0rhzYQhIui+bxxWCIzzsvfImkulUZBQITL
	QFydzd10eGmLNzElZpLfPGc/UJVRBuywohd3HPXbHhMNNTMfeRKLsYvp3c3Zd8qNegTRdllOMow
	FzG6B9Jna9Cpplr+jF4+h1flu8Kq8t01Tf1nie+pK8CAKLDozpQdL8dxAGDSGu9wkM4TTT+YEHz
	Ax3+JiKSRxqSLSHVMDKKfMV565hfzwhY7ybeh6xVErrpdJcLHaUIwqH/p+fM9+XqzI1eh0Q=
X-Received: by 2002:a05:693c:8643:10b0:376:6aea:ab with SMTP id 5a478bee46e88-389bc2298ddmr2596321eec.3.1796819385239;
        Wed, 09 Dec 2026 04:29:45 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:44 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Wed,  9 Dec 2026 17:59:01 +0530
Message-ID: <20261209122901.168754-7-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ad5933_store() builds the settling cycles register value with a shift
by 9 and plain numbers like 511 and 1022.

Add masks for the two fields and defines for the x2 and x4 multipliers,
with the register layout from the datasheet in a comment above them.
Build the value with FIELD_PREP() and take the limits from FIELD_MAX()
of the count mask. No functional change.

Link: https://lore.kernel.org/linux-iio/20250418163743.4f9379a1@jic23-huawei/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Suggested-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: wrap the two FIELD_PREP() lines at 80 columns. Shorter
    commit message, as the register layout is in the comment. Rebased onto
    the reworked patch 4.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as unsigned now, and only
    ad5933_store() changes (on i386, two jg become ja). In a virtme-ng VM
    with i2c-stub, I wrote every value from 0 to 65535 to settling_cycles
    and freq_points. The return codes, readback and registers are the same
    before and after.
    
    FIELD_MAX() is in a local variable because sparse fails with "too long
    token expansion" when it is inside clamp().

 .../staging/iio/impedance-analyzer/ad5933.c   | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 2650b8bbce4f..55b67160a8d0 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,7 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -59,6 +60,18 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier, 00 default, 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ * The maximum is 511 * 4 = 2044 cycles, or 511 * 2 = 1022 with x2.
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_MUL_2X		0x1
+#define AD5933_SETTLING_MUL_4X		0x3
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -388,6 +401,7 @@ static ssize_t ad5933_store(struct device *dev,
 			    const char *buf,
 			    size_t len)
 {
+	const unsigned int max_cycles = FIELD_MAX(AD5933_SETTLING_CYCLES_MSK);
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
@@ -441,15 +455,19 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
+		val = clamp(val, 0, max_cycles * 4);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > max_cycles * 2) {
 			cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
+					 AD5933_SETTLING_MUL_4X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 2);
+		} else if (val > max_cycles) {
 			cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
+					 AD5933_SETTLING_MUL_2X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 1);
 		} else {
 			cycles = val;
 		}
-- 
2.56.1

