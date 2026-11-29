Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986455;
	b=ApVNeSqbW6FUhwNCyICnuPCxWvewW+87CZp75Se5whQH+spbvw36pYCvJGCaCQ2PHFg3
	 jC1w/qAs3I33EGD9IwuVDEB62gGMHo5qEq3VAYNpZWsZiY4uVslzcvw6lswlQeAQNZPGJ
	 6/0ocTTWi3MIYaOGoZzQFGICvOreoB0PNrHwrd3yeoOcrF3mPaJ+i8cRCZmZ9/oFAvD9q
	 Ydkz6JTUCoaPGlJJBvIplKAZhyHXLAwgUgWqRf1+DRxa63cvGFij99yArqTxGpRsMDvV0
	 9jtAfe2nHFObCSqgiZa3/E/5K3IwUb/N9SmOdk55ktppWzMYrC+yygMrjCSKi9RJMdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986455;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SHLFhd7XgXLdaf2d9eC147pXLKZJtFXYWIxHjlfj0t4=;
	b=TEeXjpmgdO8OSaxc0ElPQ/pNhVt8rK3Jfo8R4AfRim8EzXddfIWqNb9Jde7t8+u2hW8v
	 OeDF+4T1XaU9HdiKKsnKp03kiUzfVxL7qj77WndHWmE/J/8StgKvzRb/uW4R+7U+Ta8fU
	 oG/POQRaRpm2YnBa8UEbspzHL4eCaH/Zq2kRLRkPuxirp8gghWwbmF52giv25l9CY8ECr
	 xhD/TS0AfniQzUrkjAfnPtbbRkzYXy4xCz658v5HEHwhAg6DDDIjEIe+mTjaVsbfT1aJL
	 zRaymR9OFs2BcPQPqs9HURuI0wAQS40eLwG3PGne2+uCThrjgb6hRvrQPN9zfHx3erQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4Gc5S5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96338606A329;
	Sun, 29 Nov 2026 21:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4Gc5S5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963471F00898;
	Sun, 29 Nov 2026 21:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986455;
	bh=SHLFhd7XgXLdaf2d9eC147pXLKZJtFXYWIxHjlfj0t4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f4Gc5S5mNqm0KrVQbdftJ2kg2/bsMruNCYQkIhSR9U8EW7w7cNCvCrU/JcvlR6cwS
	 i76BKLiU8AHeAAaFr3p07SdykMRbHtWpNlVqCSABnAZcQ4/cX+yOy7GFuVrylv7O/D
	 aE9xrJ4+RADiule3LEeEwO2KnnkyTj5mh9moHN8AeGTbhvb0OFrUvNx3p+XmEU0UI3
	 Px0s/reZmq6E9BGEtDxV6eUQ/0A5/KTPbOZ2hc40UJGzfUZJcrNmEbenzVeS9BArHS
	 CYN4qxTQiQDoulvqOXjjNNBN3ivtQYrctn0b83EU68yYic6BUDcmxNkMTw+ZOBnohm
	 Rhls3jXKMaHjQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:21 +0000
Subject: [PATCH 10/25] iio: accel: sca3300: hold the lock across error
 handling in register access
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
Message-Id: <20261129-messing-fixes3323-v1-10-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2468;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=KI8T2/cdSvm4ytk7lt6nYT0+/0vDsSTxXni91CfFf8s=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPadJ6R93Hzq6zjOgHsH3WZPJZk5UcdNBqpq
 ZN+7G+m+HyJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiHu9D/4jdpJ9ZIqJ2p2uOPNbOj2WAqfC+wiXsv3E7ZBkDfNYWKY
 TqgYG59FiPoSxoTtXj1iyYBaKAjlqLUx6NE1QECeep5anQi+VhJp6YYfxK7Du1vB2D7N8ZbQViv
 NSfhhD/RfE720iKJbCDOWhRDjSgZrGQAPBYPWjhsHxCtJ2OfBRjRHNRv8MCKjkwoO+Ivu46Za+f
 TeGRzBvebW7iaYRqOa3MJh/6pYDqJcGaySSyuztQz8t6H4FxuRXF/Do+QB9D6Tol5nhjC0UABch
 8fzII1sXZOgzMkZXJBaUpM8bc1kdyTnCG/wveXGJCybcppzkGONra6yKxM63w98SoK7ulpottIt
 GwWZEFKILr4KWAt2JyVxedu2IkI9QjZIQlGbsUQJ4RvqJor1Et8rn3c7yuoLwiqDiqh2/gVA06+
 u/Zk/CMBDkblNZOzar7EVDj8PKJNcPhe8MCJm1S/Num6Dl5TNzEIimhLif7r4wmloU6R5O0r3if
 wpDbnPrQ2jZm+oTfaOG/QRRJTMWKgJ5U0hoppUczRuf5H0E4s4Qmk4X96hzp0BUonrtRZ2wR2Ih
 siFsNtXt7VTCWJ3DPwq8D2p3GHYyxxCISToTEkCRMWXku66pQlP2vN2sfhDSxNcY0JgN7J8AWO+
 udza1pSUD3Uuo7bU77j1GcAkAPsOJSYKm1q3GKA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

sca3300_read_reg() and sca3300_write_reg() drop the lock after the
transfer and sca3300_error_handler() then takes it again to read the
status register. This leaves a window in which another access can use
the shared transfer buffers, or read and so clear the status, between
the failed transfer and reading its status.

Hold the lock over the entire sequence.

Fixes: 9cc9806e2217 ("iio: accel: Add driver for Murata SCA3300 accelerometer")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
LLM found during larger rework. I'll be back to refactor the driver
to make more use of cleanup.h in that series. Hence keeping this focused
on the fixes.
---
 drivers/iio/accel/sca3300.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/accel/sca3300.c b/drivers/iio/accel/sca3300.c
index 67582cc34149..010930d02871 100644
--- a/drivers/iio/accel/sca3300.c
+++ b/drivers/iio/accel/sca3300.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/crc8.h>
 #include <linux/delay.h>
 #include <linux/kernel.h>
@@ -282,14 +283,13 @@ static int sca3300_transfer(struct sca3300_data *sca_data, int *val)
 }
 
 static int sca3300_error_handler(struct sca3300_data *sca_data)
+	__must_hold(&sca_data->lock)
 {
 	int ret;
 	int val;
 
-	mutex_lock(&sca_data->lock);
 	sca_data->txbuf[0] = SCA3300_REG_STATUS << 2;
 	ret = sca3300_transfer(sca_data, &val);
-	mutex_unlock(&sca_data->lock);
 	/*
 	 * Return status error is cleared after reading status register once,
 	 * expect EINVAL here.
@@ -310,10 +310,10 @@ static int sca3300_read_reg(struct sca3300_data *sca_data, u8 reg, int *val)
 {
 	int ret;
 
-	mutex_lock(&sca_data->lock);
+	guard(mutex)(&sca_data->lock);
+
 	sca_data->txbuf[0] = reg << 2;
 	ret = sca3300_transfer(sca_data, val);
-	mutex_unlock(&sca_data->lock);
 	if (ret != -EINVAL)
 		return ret;
 
@@ -325,12 +325,12 @@ static int sca3300_write_reg(struct sca3300_data *sca_data, u8 reg, int val)
 	int reg_val = 0;
 	int ret;
 
-	mutex_lock(&sca_data->lock);
+	guard(mutex)(&sca_data->lock);
+
 	/* BIT(7) for write operation */
 	sca_data->txbuf[0] = BIT(7) | (reg << 2);
 	put_unaligned_be16(val, &sca_data->txbuf[1]);
 	ret = sca3300_transfer(sca_data, &reg_val);
-	mutex_unlock(&sca_data->lock);
 	if (ret != -EINVAL)
 		return ret;
 

-- 
2.56.1

