Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986475;
	b=jbYzwwElaYbFY1gDd+D4SgGX3QlWEesNlj9kR45i36CFLeQho//FRdZWIH6Z2J+GyIaw
	 RRhSk7CEpx+LmJm/nea2Wkzvemkhft4zaaEVmTMWuzfDirAwMAGR3lehhFaQViyyAUR06
	 PR/INhMWPSeKgr0+MSGcmUe3+NJQSjguIYhbJKuvQk6Ez5R5oSyy3W4Jpy9tU0LmqPsWJ
	 N6pkpguThPC901GECLWfB0aYrnEAyin5mPjlPqhJo5BI7eKfFoeCx4JPQKdkztU5KNYcf
	 syPaM0OuEYj0mbG4gEGi/Au7G736C+JFhl++vevhgRhUAXZvyqXSSO0S4gh6Sdw3okg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986475;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1+4JAkzdkrdKVP8sMCJ7QsZnLu9BiBxazHHTU+RGa6g=;
	b=NBM+wvOvSlM4U9HmH19Aoh6vnW8nV42AM1LbB9HumpGXnwMIqUlYApwZW+wihqrHrHqn
	 HHUAqIACeHhgOVsH1lIN20ZWH//7BfhnTLLrFFZLFWifv4ZPh/uTLvOkB7fXRjQUHHn28
	 kUPrBvsNSrtM2MzLZFLeffccA7iDjvQ94QDj80oTW0FjASmNw3Eav9nt7yF3p4iY04OCK
	 ErygAuB0bJvj+6GgrtVp7zbmX9MAUztn1RRNUnBL9U4xwqVhWlLPZ6gpF6ZJUo3rimIM+
	 5SHsyXfXPtMNUpPB8DoDBJxhnS/q4nGdsweMn/LvVlmvF5WwS5LaGQaSrHySV7mzGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XSEv8/az";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7F3606A31C;
	Sun, 29 Nov 2026 21:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSEv8/az
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8210D1F00919;
	Sun, 29 Nov 2026 21:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986475;
	bh=1+4JAkzdkrdKVP8sMCJ7QsZnLu9BiBxazHHTU+RGa6g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XSEv8/azvirozrmWwSKXvY901KjYmOCIIkqXWvVkWK57601byJx9wKVwF2B56uiSe
	 yf328cGB863FtdoQh6asfa//P0m3Zx9Ir/yQrshi3YitFAyBiPL261Ctt08KAwMglc
	 0rqzoPmZ9URuBTNeK7eQlC4jvP7PvWqWDvW1qKYBjoLTGKKwt+jz3cguyr2VU4GJwR
	 EbgBFtwjQTmdAVdSJYEuowFmBFqtGRscSb8ROwTdVOjY+raW8q8RcTUQ27BbtfTcnj
	 WnxfuduOm54QYBULvmKEh0UCuMYlftWb2iva0u6dfKagjYOGYCSBm3EDCStMoOAXA1
	 eve6WE4Hw58LA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:32 +0000
Subject: [PATCH 21/25] iio: chemical: scd30: claim direct mode before
 taking the lock in read_raw()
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
Message-Id: <20261129-messing-fixes3323-v1-21-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2865;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=qsqBRzlclX/ZCte/G8EUqhUTTAdIBmAeagEX3J+w0Pc=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPby7djaY1LE9J7zg01lfyVDvGcRV0OJIE4j
 VXJ6DA3gtaJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiIZ8EAC6Z8E/cdrysevrinjGoOMkQ2i3JWnKf5PovPJm8Y3zFux
 cT8t1lij8wt/d7vCzObVovAoqSWP+hbOdJyHL2Z9dkAd6YVGf6uU8x55zALYT/2Rvw1sNGjWP2z
 ZPwuRfzayx/RtIh6nam6kVNCy+ZJclYad1k5TbaWW+vcEKnB4P6jglWt4tbUW5SPOejxOSCwJe2
 1HfUlW6uAYG/yakmCY94UDAe4p3U8MHxCp4yUY/YjT8askArGgla4npJpeW0YKj2urkjSlPeWxh
 tD19DzA3/bEF66PKSMBSiA4zA2EhrqN+SWARd0sTmy9tm53czLnX0695wQdE5AVtDzCpwHys7lG
 /OxRN4E3fF1jUbxGDAKSqTNFR0zNrpixNYZQeXGkGwePtgn3I7kx9ssYOOzm6GCQ2dyRfvBmDBR
 rTIolMLsVvOGVhqlKeU7lu4/8hXAxS36YclrWnVjM18ZpAKGHXaDlDh3HruZLOmM+W0igZQGZ1u
 T/WjwtIsCr6S738FbqPeB7s9fQRagwUFAIr8+K6SUFT/yV9VCIJWbGVK8z9D4G8CDcnCMH9Rrfd
 o6dH6Kt3uSgGAA93KCMaK5uCWwbif3BgMKtSs9jM2+bg/yyjFbLj3GPTT4FjgDu8nheoPL9iRdE
 aarJLxbqv1InO/tHshJ2XNq5+EjsD/8bbf6YxkQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Prevents a fairly hard to hit deadlock.

read_raw() takes the driver's lock and then claims direct mode, which
can block on the IIO core's mode lock. The trigger handler takes the
same driver lock, and disabling the buffer holds the mode lock whilst
waiting for any running trigger handler to finish. A raw read racing
with disabling the buffer can therefore deadlock.

Claim direct mode, using IIO_DEV_ACQUIRE_DIRECT_MODE(), before taking
the lock. To allow this, take the lock only in the cases that need it,
using guard() with scope added to those cases. The scale case returns
constants so no longer takes the lock.

Fixes: 64b3d8b1b0f5 ("iio: chemical: scd30: add core driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found during preparation of a larger rework. Expect more general
driver cleanup as part of that. Here we are focused on just fixes.
---
 drivers/iio/chemical/scd30_core.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/chemical/scd30_core.c b/drivers/iio/chemical/scd30_core.c
index 2710a3cf97a6..7437ecd86290 100644
--- a/drivers/iio/chemical/scd30_core.c
+++ b/drivers/iio/chemical/scd30_core.c
@@ -213,32 +213,36 @@ static int scd30_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const
 	int ret;
 	u16 tmp;
 
-	guard(mutex)(&state->lock);
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-	case IIO_CHAN_INFO_PROCESSED:
+	case IIO_CHAN_INFO_PROCESSED: {
 		if (chan->output) {
+			guard(mutex)(&state->lock);
+
 			*val = state->pressure_comp;
 			return IIO_VAL_INT;
 		}
 
-		if (!iio_device_claim_direct(indio_dev))
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
 
+		guard(mutex)(&state->lock);
+
 		ret = scd30_read(state);
-		if (ret) {
-			iio_device_release_direct(indio_dev);
+		if (ret)
 			return ret;
-		}
 
 		*val = state->meas[chan->address];
-		iio_device_release_direct(indio_dev);
 		return IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		*val = 0;
 		*val2 = 1;
 		return IIO_VAL_INT_PLUS_MICRO;
-	case IIO_CHAN_INFO_SAMP_FREQ:
+	case IIO_CHAN_INFO_SAMP_FREQ: {
+		guard(mutex)(&state->lock);
+
 		ret = scd30_command_read(state, CMD_MEAS_INTERVAL, &tmp);
 		if (ret)
 			return ret;
@@ -246,13 +250,17 @@ static int scd30_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const
 		*val = 0;
 		*val2 = 1000000000 / tmp;
 		return IIO_VAL_INT_PLUS_NANO;
-	case IIO_CHAN_INFO_CALIBBIAS:
+	}
+	case IIO_CHAN_INFO_CALIBBIAS: {
+		guard(mutex)(&state->lock);
+
 		ret = scd30_command_read(state, CMD_TEMP_OFFSET, &tmp);
 		if (ret)
 			return ret;
 
 		*val = tmp;
 		return IIO_VAL_INT;
+	}
 	default:
 		return -EINVAL;
 	}

-- 
2.56.1

