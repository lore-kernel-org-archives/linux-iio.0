Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795954701;
	b=ZwJ8hU9G2Wr6iyBA2Qe5WEf5PGvyv6MJzazVRUyLZwTlLcR/geLZ8lcDO6OCYEBucJpY
	 QRIkLJFxpvP1KLq4XGCQIvUHiAbfW+6lj5lwTyxdjLpbFqi3Ujm9CAH2CrwJEzBzuaGCs
	 1dkc6mg2UGOFQ+DG0Eq+yzSgYv5hDjAZSvUAYIS1kKdQruLyEhZmFwH9z7NTLNRLkhQji
	 zdz/GfBNSqsf6mpXcPkWlBATqizaazgcSewQq0lF2XM6FW1VsVo6Aob5PIcpPRPP6coRZ
	 eA2qRNcAC0XmR5eaM/rgWlsmAdqHFTmc54GtpxwLIlnU5vJXyJygtlQtcMnuw6tQdww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	b=hYmbuP5QJJiTp4CZxEiTUm10PBO/bjZ09Fmv0ubAF8kk5sGXLAAst7BymUjq64fDN8/4
	 nElBXT6aOkNVWi/2LcdVBNNfsxyp2PfIoiRPleQg3U+17bt0NCNG9fBaJsra4zBNBpcJI
	 MNMvDbJAKKBgNgAwV6kwUdT+N7NXLm1RkwcKqMykk1X/AkC03KVLvcfXNJKJXWDATaqna
	 MZzhYTC4bHXKti5ASwWQqSNBwDntFwEiQkpp4kkdMPvYsJ8oX6hpws2g3sZXcaom92pUd
	 F3N3q1bDWElLVaXTBfMZoeuNmmKgmCGv+2jFVcoNg4BqyRxLE9bG7GHaeoOU7J+yyuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5QrN3Z8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16198606A32E;
	Sun, 29 Nov 2026 12:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5QrN3Z8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795954700;
	b=h6C0p3BkOUc75DDdHOCtJc5l7Tq1RITX0+12WgJCxUX+VXA8ntq4biNqfuSV3Uw1k5+q
	 mTG3fTQI2/mRtuG/kmCO8vVdaiRJP1JR755HgbNN+9UrSKGWjJfP3lHJg5RSvc7KZ6N9j
	 msGdpT3BYQSOeWGpLloRHjqX8U+gsS0aVzerKNccICdt+YgraQl8bcpII9X0bwMgVz+JU
	 Myj7v9CIbroI1qQF1jCvMH2FRhW1pCD42wQy5N2dZ4gE5HmnZ8/ESOL/s0yW+8QEXbXmI
	 8icuvrJl1s6tiJtDJPI3yMe0uVc8ndWXjoFxy35ahwdLteS4jjulYEk/B9pcAiw25yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	b=Iiubq055n6bQWhcXsc5ckKQ8UxVPKnz9fMWYBFOrcMXpk8ZSQZciu/HKTL559DvO+DQy
	 Ccl1Ve32IYhc/Dp5qeT/f4DCbMKKWLjkWPpf8P/J1HeAIWFMxFy17WJFjsFBgICtJUMlP
	 yn/QMcAojU7ep8i3MDM+POuDCtMzkyW++uczlcVUVfXEUJt3Xe7MDnvXLEp2YFZFceHn9
	 y72PVTV417rn5fJcdhrmG3pi+fYF+H9k+eTbsJk2QvRUviplHrsbiN6W5RwfNm5M4ezcM
	 34yOjjhfLA81UTHvKP/ccU+NklH4NNEG9dK+KO4wBeAPMYJtst5DYsOUWlFIdH7ejBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A86B31F0089A;
	Sun, 29 Nov 2026 12:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795954700;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g5QrN3Z8d4Z2c3IxtfetYDwANpRuPP+xpcVW27JDSc+V+HYxJxa76GOKaxuRraOev
	 iMnTgw0dkAiuChfkwhlvUVwR10CiA3Eozjpb63nQ3rcHTMPsUpWgrNsZuCN0+gPr+u
	 UYWSzkO/Rs/1W3GpjoQFqJGJLoOdD3ALH4BmNQ3GrvNHXhmpwI0a1N+jdEt/eWocq+
	 KwwQrKszsu0CEA4jj7hXcJ57/9EK6rbIRkJhtFejDRnhv+zLJ2n9jyXpFNfA/QWjsR
	 i3S04jCQypMgzDjKSx7nwS8NaHve8+CvCwPHRNAKS4BXoFC1BHjs4jZdrbnzK3+8Rq
	 fy0WsWkNI9KnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 332954E47C;
	Sun, 29 Nov 2026 12:18:08 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 12:18:07 +0000
Subject: [PATCH v3 3/3] regmap: kunit: add tests for values wider than
 val_bits
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-regmap-kunit-val-bits-v3-3-499917221d04@gmail.com>
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
In-Reply-To: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795954687; l=4027;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=NIF0WBQgVOEH4Nd9846ijhI8IujhlgZqQqo/O2PifoY=;
 b=kDyc62/bSrA/mne6iWLhxwjBSRwI0uUSM/CT875IYALstaGHxZWMC637jA3+X+GJgEnq1o93A
 a201x4/SSfQBk46OKKP+ln2qxgnNMxtnXyUnzpouiuT6aui865s9tdh
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com
Content-Transfer-Encoding: 7bit

From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Add two test cases writing 0xffffff0f with regmap_write() to a regmap
with val_bits = 16, and check that only the low 16 bits reach the bus
and can be read back:

- write_wider_than_val_bits uses the RAM regmap, a bus that only
  provides reg_write()/reg_read();
- raw_write_wider_than_val_bits uses the raw RAM regmap, which goes
  through the value formatters.

Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
---
 drivers/base/regmap/regmap-kunit.c | 60 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/drivers/base/regmap/regmap-kunit.c b/drivers/base/regmap/regmap-kunit.c
index 75c251132c89..03fce20730a6 100644
--- a/drivers/base/regmap/regmap-kunit.c
+++ b/drivers/base/regmap/regmap-kunit.c
@@ -319,6 +319,33 @@ static void basic_read_write(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, config.cache_type == REGCACHE_NONE, data->read[0]);
 }
 
+static void write_wider_than_val_bits(struct kunit *test)
+{
+	const struct regmap_test_param *param = test->param_value;
+	struct regmap *map;
+	struct regmap_config config;
+	struct regmap_ram_data *data;
+	unsigned int rval;
+
+	config = test_regmap_config;
+	config.val_bits = 16;
+
+	map = gen_regmap(test, &config, &data);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(map));
+	if (IS_ERR(map))
+		return;
+
+	/* Write a value with bits set above val_bits */
+	KUNIT_EXPECT_EQ(test, 0, regmap_write(map, param->from_reg, 0xffffff0f));
+
+	/* The bus should only have seen the low val_bits bits */
+	KUNIT_EXPECT_EQ(test, 0xff0f, data->vals[param->from_reg]);
+
+	/* And that is what we should read back */
+	KUNIT_EXPECT_EQ(test, 0, regmap_read(map, param->from_reg, &rval));
+	KUNIT_EXPECT_EQ(test, 0xff0f, rval);
+}
+
 static void bulk_write(struct kunit *test)
 {
 	struct regmap *map;
@@ -2004,6 +2031,37 @@ static void raw_write_read_single(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, val, rval);
 }
 
+static void raw_write_wider_than_val_bits(struct kunit *test)
+{
+	struct regmap *map;
+	struct regmap_config config;
+	struct regmap_ram_data *data;
+	void *hw_val;
+	unsigned int rval;
+
+	config = raw_regmap_config;
+
+	map = gen_raw_regmap(test, &config, &data);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(map));
+	if (IS_ERR(map))
+		return;
+
+	hw_val = data->vals;
+
+	/* Write a value with bits set above val_bits */
+	KUNIT_EXPECT_EQ(test, 0, regmap_write(map, 0, 0xffffff0f));
+
+	/* The "hardware" should only have seen the low val_bits bits */
+	if (config.val_format_endian == REGMAP_ENDIAN_BIG)
+		KUNIT_EXPECT_EQ(test, 0xff0f, be16_to_cpup(hw_val));
+	else
+		KUNIT_EXPECT_EQ(test, 0xff0f, le16_to_cpup(hw_val));
+
+	/* And that is what we should read back */
+	KUNIT_EXPECT_EQ(test, 0, regmap_read(map, 0, &rval));
+	KUNIT_EXPECT_EQ(test, 0xff0f, rval);
+}
+
 static void raw_write(struct kunit *test)
 {
 	struct regmap *map;
@@ -2339,6 +2397,7 @@ static void test_init_limits(struct kunit *test)
 
 static struct kunit_case regmap_test_cases[] = {
 	KUNIT_CASE_PARAM(basic_read_write, regcache_types_gen_params),
+	KUNIT_CASE_PARAM(write_wider_than_val_bits, regcache_types_gen_params),
 	KUNIT_CASE_PARAM(read_bypassed, real_cache_types_gen_params),
 	KUNIT_CASE_PARAM(read_bypassed_volatile, real_cache_types_gen_params),
 	KUNIT_CASE_PARAM(bulk_write, regcache_types_gen_params),
@@ -2376,6 +2435,7 @@ static struct kunit_case regmap_test_cases[] = {
 	KUNIT_CASE_PARAM(raw_read_defaults_single, raw_test_types_gen_params),
 	KUNIT_CASE_PARAM(raw_read_defaults, raw_test_types_gen_params),
 	KUNIT_CASE_PARAM(raw_write_read_single, raw_test_types_gen_params),
+	KUNIT_CASE_PARAM(raw_write_wider_than_val_bits, raw_test_types_gen_params),
 	KUNIT_CASE_PARAM(raw_write, raw_test_types_gen_params),
 	KUNIT_CASE_PARAM(raw_noinc_write, raw_test_types_gen_params),
 	KUNIT_CASE_PARAM(raw_sync, raw_test_cache_types_gen_params),

-- 
2.56.0


