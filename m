Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560092;
	b=wIkBCWqzjEFEt9JBJJyP9OazuQwFtZDY+mwtPi27ZBwmE/3fTfvv9V3siLlc05vTTqfa
	 Z5zsopDMpayLNtsdVlFZ7irYxU3UR+R2Me1yecynVeM33hPOhumXAMmtoUyxxxf0S1w43
	 a3OCek9A9dfe382iCFaa6FWi89mcWMfwhJgfdL4D+MVYVWr6s1kei7hxjBFVj9R5JX73R
	 Biidmce0TOD+e/fEANrfGAN8alOZnMxsO5XUTtoiC8h5xwYb3LQpKZqjeTFNHjmi0Fcyn
	 BzYqzk8E4d7jm1gjC0sXLTlMMNM/vU7favxlk+cS4lMKVlnfp5YVae9/vSnvrahv+cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	b=QGAoG++YUJytbJev6HsfTuXmiuA7CawRpZi2cgCOuahT37MTchaS9pY8Pg4zN8E4Unxl
	 UqA16I1dTuSTfnM1bQXthFcT9JvKSGVS9gu3tRhSXNWTGsFrGBGOsBGRJp6UJ2pgWmfst
	 3VUVbga7qh9fbpz3HJzqNJm6QDLMeRAY59oGI/7IXHj22ATqaAMxnrYvJB86pUJd85ueU
	 RSBe+bPyqYWj5QGMVsJg1HqrojKQDHP9FSFRzbeJrGZSgjczYrTJ+RkM7UqzixfrFh/uG
	 tW9jqPTiz9aYt1ahyheXZocYm0O1RvLbbyJdwpa/pEChkjQztraqptV4oX3BAKTR4pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4uvCkTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AE8606A687;
	Sun,  6 Dec 2026 12:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4uvCkTQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796560092;
	b=Ukm54+8Og1DL7wW8Dw6e7IHKC+FzBsph7fX22RUnmsQte9CxHS0ykkZVRAGYjA11xL34
	 p7+Ifr5VUIK7vTn/HO2oeJGMczRgdzIxUP9TzBadRI/9Ybnb/+I0zNTc1cJErFP+dVQA9
	 CmfOfOTyNB/dOkrfNODFQougmUNUg6UyqALJVRkj6viLXdT9JBagOYu2RjF24x3ccnb4g
	 dw8uHaUuJ2e5ewBUFGdLeKnJLOV0cN969o4TAMVHATFM034KYk6pvoN2DX2Hom4IYerYf
	 Qs0OHu+oSEKTqVxrT2ppM4oROpIaIGIbs164OGfZFlnIcM92pU+tfeSnPBk2XLCCVkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	b=Pnn5cJfaewpIVz8W8dU1G2pzUVbNStmlQt4SJ/qiQT06nn6lKPc1xyi69nq7zuj+xoMq
	 NhZtjYk1YAefwAQ6gZo1k13qt4qgkYGz4AFf6zH5SmbqZnZSgQHISkcP2jNPErZyNwHYd
	 fLNVERUkAl9GcTV3YOcRfAUx95P43c5vyC5lobCev1djoLzy+EAblsyqo0eo3pXu7WC/q
	 +7nrGGjx8hzkJq9WkD8Tq0i2MLjqPmEweNvX2ft+8rbrAKkGGRaRL4RtFxJLwkzN+n8iy
	 7KsIH7G/R29vwdg50zZRLDe5LVqA9ufcmBPy63KFAmPMdHZZUfs6XDmobV33FNNKEoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AF9D1F0093B;
	Sun,  6 Dec 2026 12:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560092;
	bh=8GNM2iRn3IMWwwffJJaIRtntjagiZlQ5lHneh47iQk0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i4uvCkTQycrqYIyNONzcejsz+7kfFmpFv6yhulr4OXaEx1gmS/o/e7tJT9zQJijVa
	 cNQYzj56vBSB/hZ+7Q+eN5Gsss3pYUfcRWiYqTsgmaAAtr1nlDxXYfxtyeEAYPcfPu
	 3AzwbCrLcQJMkD92lw9WwWGqhOiRL8rhi1obaaRHOJ3ZHXtvEIRWLjHc1b/3ygatbY
	 84LTz9CCySF86X6d4GGvW4L/O10rVGv2iaPhxkynPlobkkeUgXBqyH3sUs943fAKfO
	 q8rmlDvGjBZgtg1q3SQtSJ8L0KDEqgonM9NIjkTbr5/J1s7FHFs1FZVKcnsh+QS7H2
	 k1xYM/bTngjvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF56B50774;
	Sun,  6 Dec 2026 12:28:10 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 12:28:09 +0000
Subject: [PATCH v4 3/3] regmap: kunit: add tests for values wider than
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
Message-Id: <20261206-regmap-kunit-val-bits-v4-3-b8b9bac69d9a@gmail.com>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796560089; l=4027;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=NIF0WBQgVOEH4Nd9846ijhI8IujhlgZqQqo/O2PifoY=;
 b=1Ebf0X2UpYm+6+VF+orTUbbBo/eaNR87ACACrgFE+1Jatu0nchCz6LWRab4kQAyzk9jM0ERvo
 DPz2S0vQq4hD3rBzY65To8ShefqzgMvK+kmTNPXdVtJRA2zsoinRvFK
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


