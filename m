Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986470;
	b=Jba8btIcAlD8Nx2OkccMLl/ew/4UfO2J7VBH+wnKul8WX8GOs2KECgbOK9qoGY4ZY31T
	 Jm/F0vSFora+06tx5BdUqHrAie+JTAm9uJN1XpiKK8aZPfoP/2gfGUaNQyCJ4F8JGRrWQ
	 OzJjcvWMxK7yy+iGsZAVBYmERVaNYqmm1Wq3Rndq0McVyfz8unUOzHdYlhcv5LPT8Hv5S
	 ZW9CwNHUjXb7tYvZG2bHCfGByAo60qD0OuDaHDfIz9x2cxxeXoftSFWyoiMV2bjF56cSi
	 yw+7kaznNmAmu3lcwPNZIZrhp0x2a0jivWV14KxUvIQC0EqHgOFrNcdZppTskc3DB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986470;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9wLCCjJxedLS6hpQoysACG0yzdnMb1EIiVpLoL9TJAA=;
	b=Cn2bVCdRcAfuOqanf5zdtiGpat6LZu1mDzzYBYZPcHfH08LdpVvF8x68FTfHsb4VQfwh
	 qeT6ZvabjCqZ19oA5sK9SPpP42smALhn/NVGmlKSMQ26y1tDpNL5/BhrJkkcSuCUgcT6G
	 4XkyAqa9pz+iIl2t1jNx3BQBP7ayAKr/2N373TeNNdEh6U4S/HpWhw039rai3XlSAv0ir
	 pLmX0wfr8iuDhbGP9dG5FgBFJ37823aJ/O0ffJ8oTstYjLeySbqSI5BY8bKqgqGx6dQ1x
	 gulrXN+xmfN1zgFJu3h3+xt/BiQ9lVu6U6ZKQjcTHai6+vrt+j2DB7ejhZ6rO6ToAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRj+9MP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EBD606A32C;
	Sun, 29 Nov 2026 21:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRj+9MP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A0A1F0092F;
	Sun, 29 Nov 2026 21:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986470;
	bh=9wLCCjJxedLS6hpQoysACG0yzdnMb1EIiVpLoL9TJAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cRj+9MP9ykDstBCCP8s2+CdwNaLpizov5owve73n+H/JfPVUEuH4EpXTQucRgDLXJ
	 rgkB9ad1lRwkiav19lvOsOduCAq0qR1ezUye5Zlse85JMJYU+kokfDo7+PRFzhHuX/
	 GXQJVh1X53ND11Svu8iiXou6EqUHRK0s3ygEEjylIPRdrEWyIj5u+C/lh6ZZv+jU+M
	 T0jaU2ASBSEf2i7uwejIucw7MkjCqLtQHnOZqwPJKxVudStcWmHnU2BTmXE5xkj/nQ
	 0MNwgQ+ZFRQs7cP9SoMAFYbFtq8Tz5LxbSn+YXSWfvICPPi2lvoBcAJJdPxccebuJj
	 A/fyIyjkjZxzg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:31 +0000
Subject: [PATCH 20/25] iio: accel: stk8ba50: claim direct mode for raw
 reads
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-20-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=GTKGMmwUJG2+/eDNZEsaOxMx4gcswkoS4j/MWiu30rA=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPbvYbo5bkgWAOm6V+ndG56y+Ne0tvmqmTEO
 BWIfXFZ5DuJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiJBbEACpMyrk8tiFTwIkjt7tZQQ5kRRkLawq/LAmCeTX8oV61+K
 xTdpdmS8XsOO+S3oJ+1zMT6Dt8M5/amdqcrFxNSR5kpEe2+xmBnoxQ4ZPXsh9BwoIpS2fP8duUL
 Rul8rbVfJbAPmwPrE8CCandOuh/HW1lCNxqDcCZ5EdGQ5Gx4d4hOOhh5qNj/iGCVK97KJgTRLfv
 FKUJwC93ptHZZVuq+Mn5MEgQM2d+de4ySSkyQfx7JDjuVGctVKMvA8B9SvfF/rO525/jdY3ZAvm
 uiaTeBDtP8QhFpJSrYyDyEwHhs2ZPg0q3wMxnLq6p0fTNWsEro3IOLZaxiZbT65bYh5YwC2PYKQ
 G5DqwFYfEr7j+JdzTNhSVSbyKZQjiHa6i1SL5FT88yvHVEAjXG+8QyonJz4f6nLXUZO1RF1T65m
 7jDUBfWx7mI1XTdXkuFtuNdJ5VQmAE0l5nRu4I7J4Vjurzjc72cvzhDBYpWNQFN1rbMmVX58DX5
 M9zXdfSXi+g2SLsQiVdBgUnBM24b7UGnYS4DsIz7naP5Fn2QBp4/SqJ6ECA5JKkCMzN5Gluhcr7
 iCJBrnTpPCE/UFXvpWo2loaDxFJwABgfovOCBVgzuX3GWcGPfvEK4u8CgLqzMVWWkAk/eeKt166
 5dGUHgeeBdMNxRF3VXIDRPjuLhxPnyRL5TjVQAg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

read_raw() checks iio_buffer_enabled() to refuse raw reads whilst the
buffer is in use, but nothing stops the buffer being enabled straight
after that check, whilst the read is still in progress.

Use IIO_DEV_ACQUIRE_DIRECT_MODE() instead, which holds the device in
direct mode until the read is complete. Use guard() for the mutex at the
same time, as that avoids having to add explicit releases of direct mode
alongside the explicit unlocks on each of the exit paths.

Fixes: db6a19b8251f ("iio: accel: Add trigger support for STK8BA50")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found during preparation of a large LLM assisted rework. Expect to
see much more general cleanup in that series.
---
 drivers/iio/accel/stk8ba50.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 2ae9a97524cc..064b7767729a 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -9,6 +9,7 @@
 
 #include <linux/array_size.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/dev_printk.h>
 #include <linux/errno.h>
 #include <linux/i2c.h>
@@ -218,26 +219,27 @@ static int stk8ba50_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
-		if (iio_buffer_enabled(indio_dev))
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
-		mutex_lock(&data->lock);
+
+		guard(mutex)(&data->lock);
+
 		ret = stk8ba50_set_power(data, STK8BA50_MODE_NORMAL);
-		if (ret < 0) {
-			mutex_unlock(&data->lock);
+		if (ret < 0)
 			return -EINVAL;
-		}
+
 		ret = stk8ba50_read_accel(data, chan->address);
 		if (ret < 0) {
 			stk8ba50_set_power(data, STK8BA50_MODE_SUSPEND);
-			mutex_unlock(&data->lock);
 			return -EINVAL;
 		}
 		*val = sign_extend32(ret >> chan->scan_type.shift,
 				     chan->scan_type.realbits - 1);
 		stk8ba50_set_power(data, STK8BA50_MODE_SUSPEND);
-		mutex_unlock(&data->lock);
 		return IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		*val = 0;
 		*val2 = stk8ba50_scale_table[data->range].scale_val;

-- 
2.56.1

