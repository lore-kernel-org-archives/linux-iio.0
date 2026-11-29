Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986468;
	b=02Z9929H44I9XsvYfUhLMneFWBp379muBFuRWnY3GiBQGVZeVfPyzPFdEfjrPqZETUVZ
	 bE3P34L9yDtUIFWbIgzsGiIhLx/eDvRMsR1F68ja42ccKznA04Hiw87PhVHXwuFN8XzbI
	 yrF+oBjNMpkrSYD+JIO6Gw5fY86DurdNGp3r0VOSh/KixJIU4XSxTywwyWWdbQ5XHwu7b
	 BHwmNRoIdNzL5gbQwH4aoB0uAZdTimpko+UpYzO4oMcbEdlZmeF3tBo+GtTtJMtJ0fmAo
	 6TXAqEUdmLuRo4Fv5jWIO9ylUXT/PxFb28bL8JIj5kGzulMpRnJAPTDIcuh1eYK2kRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986468;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YtU51YzinIbe/ql4AsgcOLwXxQPMKhCSGsWRzPj+VU8=;
	b=jDCTiYlBS1Ir4bi+0BS70x6MEfG8EjA/CtH2l524JXv/6krbNCWNxv83fsGQaNCVXYcj
	 1UtTfJn1KDdnwDNipo4uJIMwNjMXFLICyOFwz9sL6XhOS7t7IA5BjWjqNJOgpc4EwI0Mn
	 pA8xhPBNIzUBGR7EsZXN6BXpP1g3gAM/L+NHg0Ltj8RF0uEpWg0XOXzalM1bZJ4r5Baec
	 HQPYN6WLf5H5zglF6LOg8DIDzaULlO3jNE8ETNKsmX8RlS3/8cmanH1DRqqRu4sSLgMu9
	 K8G9wesl62fs7Pauxh1e1EB1u0+jyNj5YNrnVKtLXi30v6kEcfDKxfsKv0jQu6WVwaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktXz21lt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C8D606A32F;
	Sun, 29 Nov 2026 21:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktXz21lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E931F008A0;
	Sun, 29 Nov 2026 21:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986468;
	bh=YtU51YzinIbe/ql4AsgcOLwXxQPMKhCSGsWRzPj+VU8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ktXz21ltiKOG+JqX4mvL/inVDDW30bgTpYKHl3PjZraaTkHKqzb9q+/GZwQ0cJwCv
	 uKsqsrcUxtT5B2QR5tRHvoHAxwbfEBHh2pD9EJbuLh1zXPYoTT1l8tgAPRIyxzGJ47
	 xfkkWOJMxfsOG86IRCWy46eVMGhud/FdFHkt96NWQyZ5y7h3dl3b8CsARQPsgW28mh
	 U+7Z4zkHa4ddS/liZrYI/gyLmIPF5w10gRdKt0uAY/4DtDWIJsZ7GOdeDBI/MvKwii
	 cRuUJIzP/WZkjpKm+/eB7oRclMYnsSz8KM0Rk787Kq+D3z52afHXNXg9nGgvW/jtdn
	 zDOSYbF3NNtsQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:29 +0000
Subject: [PATCH 18/25] iio: accel: mma7455: claim direct mode for raw reads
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
Message-Id: <20261129-messing-fixes3323-v1-18-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1799;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=pkTvQhOvRggYoxs+bDqZkLLnd8zLY4CPzxabzKTz4lA=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPbyVACo0ajXref7nq15OtF+lyRig3y8IR+R
 ISBWOBSZWGJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiI5zEACdFzH10lnIAUperMlLWpXsgnBlEY3bFIHB3+PBPQt8X1G
 Kr8s4OxG6lnrVx+cR7XrU3rjldX3uadkz13c8mbNpkDdNXMg47t5xuIDsErrTtZO0vLM/RhgM2L
 YblQ4kvgFFlnK56Hz9xJGlGgQi88cNFsQqNUK+UGFhy4Gtfpz4ItPArpjFE0PCa793SkeRAO9GM
 xi3xzeP6udKJVFO9IFbj6N4h6gtMdr0yfMy9UW9a8beXrscczyGeW9TyqyAbrKFpdG0eXJ3bMG6
 Bkon3lgOcCJShJ7VkRAfxbPTUd5XGok3sq2ZIRRR+iM59Yw9Ct/SDW9yTdjtlqQmmVwFiPA4G3q
 jUmE4UKxQXNAv7fIfai6TsX9nUn4nsz+rjszx1FFGeUM9zYZ84sS76Aqo02CXkm2m1kM5c6EQ6X
 t+xOR22qP3zXpL++jFW+D8ryuX4c6X2FTYh4O+3i9PppUOrJPeq5T5kiNyRfK3gYOTWPOCFNHCp
 Z5PTGqrOMSMNC8BYz28IxGFnlp/RzLb2x9fuaDEuS0RexbEpORt6r43sysNU89rTh06n4GNLRwG
 JawMUGG1mqoqjHSp/1dfLw9VDMM0ctbMVh5R1cUmEcjHXsO0U61b1+ggChxtLUvwpzU/wr8egPV
 Wm2CyHjMHaHrTZxfNupevrmc6qTl+5S0t1nglBg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

read_raw() checks iio_buffer_enabled() to refuse raw reads whilst the
buffer is in use, but nothing stops the buffer being enabled straight
after that check, whilst the read is still in progress. Given the
use of the status register, this may end up stealing samples from
the buffered path.

Use IIO_DEV_ACQUIRE_DIRECT_MODE() instead, which holds the device in
direct mode until the read is complete.

Fixes: a84ef0d181d9 ("iio: accel: add Freescale MMA7455L/MMA7456L 3-axis accelerometer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Note that this was found during preparation of a more substantial rework.
For this series I have kept to just the fix but expect cleanup to follow
shortly.
---
 drivers/iio/accel/mma7455_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/accel/mma7455_core.c b/drivers/iio/accel/mma7455_core.c
index a2b5bdf14dde..83e8d93fd5ab 100644
--- a/drivers/iio/accel/mma7455_core.c
+++ b/drivers/iio/accel/mma7455_core.c
@@ -10,6 +10,7 @@
  *  - Events
  */
 
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
@@ -123,8 +124,9 @@ static int mma7455_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
-		if (iio_buffer_enabled(indio_dev))
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
 
 		ret = mma7455_drdy(mma7455);
@@ -140,6 +142,7 @@ static int mma7455_read_raw(struct iio_dev *indio_dev,
 				     chan->scan_type.realbits - 1);
 
 		return IIO_VAL_INT;
+	}
 
 	case IIO_CHAN_INFO_SCALE:
 		*val = 0;

-- 
2.56.1

