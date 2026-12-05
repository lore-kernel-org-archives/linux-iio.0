Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455685;
	b=LGOXAoTTNtjsQrWqAPr28ntm+jM0floMofBwKUOVHucvXg4kWxAjJjyDSgiKUZ9cfK2s
	 nc9YvBDMM/W0Z0SVsC+ooq4eszein27+H1MLL6RwNOVEgkuoAfcDk0uVsLS6jOiPzWea9
	 wPXV/fCc6vwK+vxVvUX81AfBY2o8ZaqdT393UcE0xN6YOKxMSw+BYGNuoKv8+Cfl/nBuB
	 SiHtQYFhpvTX+prAWv8d9JhEaEMWltI5yPGknmk7rBCb5x8OTss5uHxq/P+LR/StA21G+
	 9g5S7JXqrvjF53ki38X39EpAlpnIXiPJ64wb6S6R28QrFu5aCBK5wtpxRw7l+ar5xNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
	b=lfJkDWAoJnVXeK3ALm+cPcQLKnFZxl11bcTULcET2SFH7cPZ/5Edi0+6p55pxt85ccwu
	 fewiESoqvaJjk7GqKVjTXNohht3b/rZ7pPmB0DHDFUEgb1TXFxoatXlvi3pQaVamKth/C
	 7q7sO79iSs4SbKOjB/PgU7/+UpdYDaCyM71xH3/b6Z7zZZYH1Qb+TBQraEwYiZcydqfpg
	 oS6Z+uSs+eTGS2Tpv08HmZA0UwDWlKuwlGqz4w1HB4Ph6m/3HV4Iu8N6EktLoXH2eBhPg
	 vK3akEH+Kwy8h64q3a18ICZfO4aMf+X7sBhjyjPuliOaCw4xAFhvEN8nqow+9K6HUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HknKoDJ9;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6E6606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HknKoDJ9
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso2309209eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455684; x=1797060484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
        b=HknKoDJ9YYY5z7ZLLuRV1Tjnn0emtCqKM+NXjKNC3EwfGz4LBIf3KeMOM4T9o0Ltn3
         U34pQCXxMT/Fwpg7+NEFREFdIdReRp4ZJookRD6Zo7pdsCZC+kHBD0qxu8GppW55t4vC
         De/mjjkpn4GjIv4cWiRtBifsu55jNt/sshwGrAXfjubb8IHMrLp1TvoeQJLa+SM/02As
         2vh0bTuAmm2vDT5N/4xuA6RuQf/k7dRXLfb2YT6x5lceuCxvNj5SFGdAM7fhrP1vZJS+
         zTkG5qdJqR8gZMpnYf7GjziWeTJnjMPmy9hcgMMW5pFKfy8/KI95thzTiY+mK52PgDZK
         MuHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455684; x=1797060484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
        b=n5gWesaMhHkbCooJBy17fbpqsGvY7Og2K+MydkbQXNM3DZjEtS5cZEAiJ3wj/2xuU2
         fQhSCPgV2PmPma6b4qCZFfkFupaU8qZfxHVqrzdRBMm2olJhqSC23UeiUULJm1R3ZOE2
         7Zx1qTICgy+4oFQfr4kWQOPH9K5VVJovnVlIeqIslALVVys5ZxNY+m6AKCyeOjS27o84
         4xJnsCmmRQrtSxi7Pf/Jr8kGEetA+ViKVMRzYC7LogmVIuVAws7ydhuNafM8ZLwdSIUC
         9chAUztM9MeTJvnlCKT3/E2fzBLPqpKLyeNIxt9vgKGiIFuHeIuq5eCkDCYfO2yT//Mr
         wgtg==
X-Forwarded-Encrypted: i=1; AL+hErHEPWK9AaApZkGTY4D52IeSehxr3KaB8G/LNyEkmKJiTbp1hXm59lQfT+JMJM+Dek5kRcNGDNpGeSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KXqUCSMiwoTUONb10k2sh9Oox8KUGFmuamY4TDO/tGwlw5ML6
	sY3FOWU53l5S4Jr1M/deFpvA8Vrfj45nC/WT+3pWaFy/w+i84WZqTGkb
X-Gm-Gg: AZFdTZeCqyp9BC5SQxoMWLsji8VoBncrLfaMh5Pdtaco/v/N8u50XR1aIeexlXNubIU
	bRSVj8eqa0DUDXQ7P5JA0yIrLirqK9xINfT13wII9s1E32XfG9g3xAa825w16UJmlZn2bMzGLcV
	MuA9YUDjIb1oyoO9Hnqq7mwrmaAI+YKztMltz020rDdn+KvI9KSjBTLee5HJJH26Lygcblb2xyb
	F9FUOj6Tkt/aimYPjP6wfMwSzNQ8FebGIEu6RRohlNH+WKQ//XyNvzUaMnBXxT9L384kGhDZHYl
	VvALVnqVpJh3/tO7ecGnscvYhMkciNynKs4CbJHZeqhoBBIi90wemqUP+4VvJFH5OOYom5gVFxV
	7VTOJ2EKalWdfHcJ6SkQnZVC3Jc5IupT+ZnRlJ6sMfLOCpaAvIE4Spw63CgTjcpowEvLBDVu/mp
	MRC3Zy6s5zVyJjJRsKU1Ebmvan2pP9v+q60D6z2kJrx3C+mtXZ24hAdW/fj9R1jM9EzmFUz+YU3
	JgkNSAwKFgurY/tLkELRPviRoVRkvf3J7mnrebnTEwm0/OY6VEKcTuJTGZ/r0kVjvfOUfqvthsy
	9T2PWMSlB1Y0NoL9i4bGwnS2C+IoDuBqmgeMqALMyJTJDx5vv8w1QE0ca7tzr6WAIKaSwhE=
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr5610692eec.22.1796455684381;
        Fri, 04 Dec 2026 23:28:04 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:04 -0800 (PST)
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
Subject: [PATCH v2 4/7] staging: iio: impedance-analyzer: ad5933: group cached settings in a struct
Date: Sat,  5 Dec 2026 12:57:24 +0530
Message-ID: <20261205072727.72026-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

ad5933_store() changes ctrl_hb, settling_cycles and freq_points before
it writes the new value to the chip. To undo that when the write
fails, the next patch has to save all three and put them back.

Move them into a new struct ad5933_settings, so that is one struct
copy. No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2. Patch 5 needs it.
    
    The members move inside struct ad5933_state, so the object code
    changes. To check that nothing else does, I put the old members in the
    new order by hand and compared objdump -dr of ad5933.o. It is the same
    with gcc and clang on x86_64, and with gcc on i386.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers are
    the same before and after.

 .../staging/iio/impedance-analyzer/ad5933.c   | 44 ++++++++++---------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index f92dbcaaf034..6c6b087e3e26 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -84,18 +84,22 @@
 #define AD5933_POLL_TIME_ms		10
 #define AD5933_INIT_EXCITATION_TIME_ms	100
 
+struct ad5933_settings {
+	unsigned char			ctrl_hb;
+	unsigned short			settling_cycles;
+	unsigned short			freq_points;
+};
+
 struct ad5933_state {
 	struct i2c_client		*client;
 	struct clk			*mclk;
 	struct delayed_work		work;
 	struct mutex			lock; /* Protect sensor state */
 	unsigned long			mclk_hz;
-	unsigned char			ctrl_hb;
+	struct ad5933_settings		settings;
 	unsigned char			ctrl_lb;
 	unsigned int			range_avail[4];
 	unsigned short			vref_mv;
-	unsigned short			settling_cycles;
-	unsigned short			freq_points;
 	unsigned int			freq_start;
 	unsigned int			freq_inc;
 	unsigned int			state;
@@ -155,7 +159,7 @@ static int ad5933_i2c_read(struct i2c_client *client, u8 reg, u8 len, u8 *data)
 
 static int ad5933_cmd(struct ad5933_state *st, unsigned char cmd)
 {
-	unsigned char dat = st->ctrl_hb | cmd;
+	unsigned char dat = st->settings.ctrl_hb | cmd;
 
 	return ad5933_i2c_write(st->client,
 			AD5933_REG_CONTROL_HB, 1, &dat);
@@ -235,8 +239,8 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	st->settling_cycles = 10;
-	dat = cpu_to_be16(st->settling_cycles);
+	st->settings.settling_cycles = 10;
+	dat = cpu_to_be16(st->settings.settling_cycles);
 
 	ret = ad5933_i2c_write(st->client,
 			       AD5933_REG_SETTLING_CYCLES,
@@ -244,8 +248,8 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	st->freq_points = 100;
-	dat = cpu_to_be16(st->freq_points);
+	st->settings.freq_points = 100;
+	dat = cpu_to_be16(st->settings.freq_points);
 
 	return ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2, (u8 *)&dat);
 }
@@ -348,21 +352,21 @@ static ssize_t ad5933_show(struct device *dev,
 
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
-		val = (st->ctrl_hb >> 1) & 0x03;
+		val = (st->settings.ctrl_hb >> 1) & 0x03;
 		return sysfs_emit(buf, "%u\n", st->range_avail[val]);
 	case AD5933_OUT_RANGE_AVAIL:
 		return sysfs_emit(buf, "%u %u %u %u\n",
 				  st->range_avail[0], st->range_avail[3],
 				  st->range_avail[2], st->range_avail[1]);
 	case AD5933_OUT_SETTLING_CYCLES:
-		return sysfs_emit(buf, "%d\n", st->settling_cycles);
+		return sysfs_emit(buf, "%d\n", st->settings.settling_cycles);
 	case AD5933_IN_PGA_GAIN:
-		val = st->ctrl_hb & AD5933_CTRL_PGA_GAIN_1;
+		val = st->settings.ctrl_hb & AD5933_CTRL_PGA_GAIN_1;
 		return sysfs_emit(buf, "%s\n", val ? "1" : "0.2");
 	case AD5933_IN_PGA_GAIN_AVAIL:
 		return sysfs_emit(buf, "1 0.2\n");
 	case AD5933_FREQ_POINTS:
-		return sysfs_emit(buf, "%d\n", st->freq_points);
+		return sysfs_emit(buf, "%d\n", st->settings.freq_points);
 	default:
 		return -EINVAL;
 	}
@@ -395,17 +399,17 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = -EINVAL;
 		for (i = 0; i < 4; i++)
 			if (val == st->range_avail[i]) {
-				st->ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
-				st->ctrl_hb |= AD5933_CTRL_RANGE(i);
+				st->settings.ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
+				st->settings.ctrl_hb |= AD5933_CTRL_RANGE(i);
 				ret = ad5933_cmd(st, 0);
 				break;
 			}
 		break;
 	case AD5933_IN_PGA_GAIN:
 		if (sysfs_streq(buf, "1")) {
-			st->ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
+			st->settings.ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
 		} else if (sysfs_streq(buf, "0.2")) {
-			st->ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
+			st->settings.ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
 		} else {
 			ret = -EINVAL;
 			break;
@@ -417,13 +421,13 @@ static ssize_t ad5933_store(struct device *dev,
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
-			st->settling_cycles = round_down(val, 4);
+			st->settings.settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-			st->settling_cycles = round_down(val, 2);
+			st->settings.settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
 		} else {
-			st->settling_cycles = val;
+			st->settings.settling_cycles = val;
 		}
 
 		dat = cpu_to_be16(val);
@@ -433,7 +437,7 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_FREQ_POINTS:
 		val = clamp(val, (u16)0, (u16)511);
-		st->freq_points = val;
+		st->settings.freq_points = val;
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

