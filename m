Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986467;
	b=a6ox3cHU9834sLcngEnxwZYOI+6aSUfV4DGiFBNqD1IpoITRHyy0HUkuY+CvTUnZmMV5
	 a0A20RL2UN4CvLKJb/XSnyu7SCRd26WxdVE20ORwR/lXlm+esCdYYZGRYl6cNKWf1JZYC
	 rnEjfAK6ANVjvIyZUiCXmhswxeWdjb2jG1UnoR91MXMTmwYV90tpKkxkD7zvPhgVGDiF1
	 anxQ6f0gZI7QwKjK3D6a707BnMV0vQ+2E7qMoWzDRW6mgHFDeX/MjVGsFdQKFS1Tt4gQr
	 n1XTz6dto37weGTlHraA1aI8RGe8qwiYYI5YGBqUQEhp7lyT2igqmnn9rF26yZqTLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986467;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=n7qKP8RFRLELVEj9qfCgbePNrqmBE4GaU+MS3fDKAF4=;
	b=Uw6IyAG+NYCFHikLhheIqSQGbjdjbrMfrYTP8oaN6lfsfil1aKMXgbh6jX1bKrGP15Ax
	 99HOA4qd8ROA8o1BRt0jOW+RdpadYkcMRupyWHCY4OenlYJ+7DCicwQM8LH7/nDOR9xQ1
	 EUsCBPZTdYENILPqMbkMuFW7wKuutPWL5tgTEyNjtwcAEBlqDO1nWyZSmjihSKLXnN4vJ
	 9TFjRb/G6UFd2yIUH/wQon+SwBBt/VohHpH1m3qGDnK1Q0BNk1W5yMnkTh3yDb4x710hJ
	 ofoddNUkhlnhOJHURXaNNDog8mco6bvyVsPK/UWq/C6vEAiLh5evmcyCAvTEuWaQlPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng7tk802;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684D0606A31C;
	Sun, 29 Nov 2026 21:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng7tk802
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C791F00926;
	Sun, 29 Nov 2026 21:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986467;
	bh=n7qKP8RFRLELVEj9qfCgbePNrqmBE4GaU+MS3fDKAF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ng7tk8021qCzeh8sah20SpcpvbK+YbNxow5TKsb03RiWHf2GRwOPCVGaReAg1XZZt
	 JwkKFXBTWyFkmwcVhig/qn69dDeqJetId6/ffLIaPfKHl9IST9bxi93Fxry2TsteBd
	 /881RXN4SVRzZE/OcAOw97QbvFXy3r2YGwqGwAcNljWM498cuQjLbRwUEel/mS1aPC
	 /z2LMaWe+olYNFjIwRmxRe8CMcjMY6Fvcbg6IPwk/ps6P+2Qrm3PwPinTu80RzjaBc
	 jykSEohOE4s22Gu1z8K5xLA+MBkElojd/BZ0U2YyOE3eLufpmnElUdbY1b1+gUZBQ5
	 8SF21SCtYrFcg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:28 +0000
Subject: [PATCH 17/25] iio: accel: kxcjk-1013: claim direct mode for raw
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
Message-Id: <20261129-messing-fixes3323-v1-17-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2395;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=1hovpy+AtAhKM6LB5ccjGuoY/Q1ZI8jHjRHLEPjGRRU=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPb02mRq9cWtDBgT/6NcowBF4lalLgZYn6uu
 t04feLpQ82JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2xEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiFfCD/0QBAo4gCc1zdHX9pnerM8LI4fG0iOIfny4UIltCkRTJ3k
 NgSZvVuHUnOK79Jk+oIweATw6B7oMJt6NDFs77O8ou6WsMzbFMDiavWH955i53acRvKa1pD+lUy
 b/yBfkafAkqdYULPzRsK50UG0hs59SBmIaIc8lKk+YZWi9Ox50yv1dAAdhwZmLvj/X1p/lBOdOC
 oBRNH5OfgKHbgDnKnomx6WNqPIcMFQFuOVKHIoooFbIHhigbf/BcZ85JtWg3vT18YJxAV3VgAJe
 xpyc9tdyUnS295BD2xErAR9mFmOBXL68JWMISQAFUzpoFm5yZpDGhWRQQHJLKDbzMnLjcaLK9qv
 ebBkDeORw0UmzA09MGh4gV8J/hZxyK1OcphsgypaE5xg32FAxGJSqILA1FYcUpFtSF/tXk6SuKR
 9aGsLmpW9yC3wO+/wdesp2XmXWlSlHvI5grJTz1hlyoQBa26ozy4t6bnXzjIvXDsdGiTl0XEhHt
 jOC6VRxp2UaOtFT8qEdsQdnP6y8z1zpM5fLeM5kWqtsk3drBDwc1lpfsC9F0UAlK/KB3eA2U9hx
 +9aQl3asrFLgGpBH4OUNMInX4dz4m+OpYkjbuZg/iSKXnX1ZVhw6x3GkV/YB9el8G8OE8NEsy+L
 P5hpKXUMAgoPQCdKsAsRGSMc10KISSTVjJS6l1g==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

read_raw() checks iio_buffer_enabled() to refuse raw reads whilst the
buffer is in use, but nothing stops the buffer being enabled straight
after that check, whilst the read is still in progress.

Claim direct mode instead, which holds the device in direct mode until
the read is complete. Note that to avoid potential deadlocks that
claim must occur before taking the driver local lock.

Fixes: 1a4fbf6a9286 ("iio: accel: kxcjk1013 3-axis accelerometer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---

The drivers doing this probably predate the option to claim the
mode.
---
 drivers/iio/accel/kxcjk-1013.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
index bcf6b019b137..40b6d273e766 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -891,26 +891,28 @@ static int kxcjk1013_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
+		if (!iio_device_claim_direct(indio_dev))
+			return -EBUSY;
+
 		mutex_lock(&data->mutex);
-		if (iio_buffer_enabled(indio_dev))
-			ret = -EBUSY;
-		else {
-			ret = kxcjk1013_set_power_state(data, true);
-			if (ret < 0) {
-				mutex_unlock(&data->mutex);
-				return ret;
-			}
-			ret = kxcjk1013_get_acc_reg(data, chan->scan_index);
-			if (ret < 0) {
-				kxcjk1013_set_power_state(data, false);
-				mutex_unlock(&data->mutex);
-				return ret;
-			}
-			*val = sign_extend32(ret >> chan->scan_type.shift,
-					     chan->scan_type.realbits - 1);
-			ret = kxcjk1013_set_power_state(data, false);
+		ret = kxcjk1013_set_power_state(data, true);
+		if (ret < 0) {
+			mutex_unlock(&data->mutex);
+			iio_device_release_direct(indio_dev);
+			return ret;
 		}
+		ret = kxcjk1013_get_acc_reg(data, chan->scan_index);
+		if (ret < 0) {
+			kxcjk1013_set_power_state(data, false);
+			mutex_unlock(&data->mutex);
+			iio_device_release_direct(indio_dev);
+			return ret;
+		}
+		*val = sign_extend32(ret >> chan->scan_type.shift,
+				     chan->scan_type.realbits - 1);
+		ret = kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
+		iio_device_release_direct(indio_dev);
 
 		if (ret < 0)
 			return ret;

-- 
2.56.1

