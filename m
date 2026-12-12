Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064281;
	b=j7lVh7ztGcah7oFRY9ouWE1m+PFJk7AaciK1eoQhqqWHNuikySKePINVW9tqoIWAtZ7q
	 xIc4IgLmwpDHUt+ujCdxB7iZWuhKtbBvIoNRfaNapnHNBjc/LiJcUkPYKIEzKc8bYHbxB
	 xFDK1gVhxJoTZJCaTqBIPT5ANCWRaQHyyM8yJQ0W+OYoqhpsk4ga6QOx5Qyx2qX9X+kKv
	 WgCCN+VdlH5VgaCxHAcsIJ9QEPpLWZ2YCHPcdxjzh6ekvejsHDKy/41KqpsTzOd5RlnZ+
	 azTPvwIisD6OUjzRVNwMNB3X0p7mB9pnterCIhSIRo76yfz7ttx4tpOqQoRDUd3Gu7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vd1u+c0ACk8McRtru84OgKHVB4MBlG0GCJBFrXe8bcA=;
	b=mGUzrvucz+iH9Hj1+8EgyhNxghUdqYkN1/qhao/Rba/ObKpN4NVafWh4kayjKlxttDwa
	 zO+DcdhrYZbSWkzyfQTY3NJgjpsTQAwaITJs9lxH6t2vNepXeOsq8b+30kXqi3yEfLPul
	 0erEx07tBSHQWjxexa2LymbChqzpJgj+AbBdG217YejT3Xo4xWrgrzHZbeeGjNysxuC4u
	 KwV8hW7xcq9l9ypYU1RCeHGXe16YasA05JXuwCw8WvQ+thp3GKYqbddtBeg3u4smKG5Br
	 J+m/s2ISbk3cJOdOdENS0MBm+nZcrJLVQWNeHzT0CtPzIMcj3zaHlj+B6/HXO5pd1BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INXCKgg6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0B5606A329
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INXCKgg6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797064281;
	b=G9jmMRkvsVbDvpxuee/0J9x9I2Ma0gdnpbqdafA64PvsYZDoUvIJENlpIJ8tvDPqlQRk
	 FQl14a1WGcngtyWlQMiFBJGbXiqJRvMhPMu4Rb+l4c3EaaPW3Ykb13kN/WHDyCuEt2mNE
	 KjgN99Vc2P4PLtBSCU5XTWXGdrHlZ6DHxKL5OtUE4yGFB2RDyroXJUGOGeN+GmymTL2Wq
	 aU5cHaHKhJaofMuXrvdZI9i2GTP9l8XNdsgs7sun2jBs+xdByZnT9wr0JlOWArkqRrb6B
	 h/0V7Vc9xIY8eGOnVTQKnHIvsrJ6dTcMhMevmp0kOJJz2Wrkr/ivQTlvhb31nX+S3kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797064281;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vd1u+c0ACk8McRtru84OgKHVB4MBlG0GCJBFrXe8bcA=;
	b=sNDSGYJWXV81c7ubkniQmOj90GsZz8ao+bmMQo3vXPpnqVPKzsXow9vhb9CYu+EYCRJu
	 t8K4qdpC21ykJCxcXstY9fo4b4cndQdIhfjRk79zUvn5ed38XzYW23oIrDaFgZUT3ioah
	 nHiTPdSgCrwTEH76Y/wFW/eu9sFFiLWruMBu9THVo24YHGT2+F7k5ouamDbBwvSSF+6WY
	 rfAgUTlgXJM6LerrcyUftclP6c2ZDdALaOSFDPOIimyyPS7tsGRSI/E9V4KZR3rEJ7H8O
	 8Pg2WIPelBxRlm++dCkd5QTTkS0EW6olzqnU5iCdSnbRfXnvCQRpBhACbQXe6MibPYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0DC1F01562;
	Sat, 12 Dec 2026 08:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064281;
	bh=Vd1u+c0ACk8McRtru84OgKHVB4MBlG0GCJBFrXe8bcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=INXCKgg6c4hjBuVtSLUSRGGnnxoilbsUGCNgBYoluspw6Ih5PPqSss+34FY/JSElU
	 DB6ZjZ2/b3Z06TxIiR7Ds3PqYnfWwRnKqdtpttriXVK29cdqJnBnsPEBd1gX+nz0Q6
	 jnYuzj6VIIrdmrW/zrc/EHdeqVqnxY6MRvRRIXIvsBdVujpiITJZ+3xvA2sSKsURFf
	 X7pOStNTgyVNFzbsbDwGH9hbsyGpYw8Z3JgHcrm6Nd9RBPlm9zQ/05UGSpB1gaL2VP
	 kgRzXZ6MDZZ2blPQVs8opgq9gjpQEWykntMxHWchhJ92CjoB24o8JMFrbgnq6Kp/fK
	 7e8qy5cXi5dMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AEA452D53;
	Sat, 12 Dec 2026 08:31:20 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 16:31:20 +0800
Subject: [PATCH v2 1/2] iio: magnetometer: hmc5843: mask the rate code in
 hmc5843_read_raw()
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
Message-Id: <20261212-hmc5843-rate-mask-v2-1-bbe4785cff0a@gmail.com>
References: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
In-Reply-To: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 linux-iio@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797064279; l=2322;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=FEbwvis59calk3ggpjuHJ2S1HNUWFo3PhQ8ukQTRI4c=;
 b=ImWergfBxgHZWCRHEIk26HZxXQ+3nH19vYvhs+q5vsfCsczfT0RWU+RId1CRDHsZmuyvRga1X
 /SuedhHdSO9Ccz5QaHrDrgY+U6WO7IiMdrs1e4yGmPwXNCrnA2xqVdg
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

hmc5843_read_raw() indexes regval_to_samp_freq[] with
HMC5843_CONFIG_REG_A >> HMC5843_RATE_OFFSET. Bits 7:5 of the register
are not masked off.

The HMC5883L and HMC5983 datasheets define bits 6:5 as the number of
averaged samples. Their initialization examples write 0x70, which
selects 8 averaged samples. On HMC5983 bit 7 enables the temperature
sensor. The driver does not reset the chip and only updates bits 4:0. If
any of bits 7:5 is set at probe, every read of
in_magn_sampling_frequency indexes past the end of the table (7 rows, or
8 for HMC5983).

Apply HMC5843_RATE_MASK as hmc5843_set_samp_freq() does. The variants
with 7 rows do not use rate code 7, so also check the result against the
table size and return -ERANGE.

Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan. Not tested on hardware.

I used an LLM to help write the harness and this patch.

v2: Use FIELD_GET() and include <linux/bitfield.h>.
---
 drivers/iio/magnetometer/hmc5843_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
index fc16ebd314f7..f252272ad7f5 100644
--- a/drivers/iio/magnetometer/hmc5843_core.c
+++ b/drivers/iio/magnetometer/hmc5843_core.c
@@ -11,6 +11,7 @@
  * Split to multiple files by Josef Gajdusek <atx@atx.name> - 2014
  */
 
+#include <linux/bitfield.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
 #include <linux/iio/iio.h>
@@ -384,7 +385,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
 		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
 		if (ret < 0)
 			return ret;
-		rval >>= HMC5843_RATE_OFFSET;
+		rval = FIELD_GET(HMC5843_RATE_MASK, rval);
+		if (rval >= data->variant->n_regval_to_samp_freq)
+			return -ERANGE;
 		*val = data->variant->regval_to_samp_freq[rval][0];
 		*val2 = data->variant->regval_to_samp_freq[rval][1];
 		return IIO_VAL_INT_PLUS_MICRO;

-- 
2.34.1


