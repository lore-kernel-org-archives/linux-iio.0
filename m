Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796678150;
	b=mG5xFhkwqynvTIl1JkG7rHakl+xO19EHJQU/yZTsRMtH9MRc6/nDSgN2GYe0Tf4bkkJt
	 lS+C2IY58wb47h/2a2G82Rl/FJBs4oWIR+t1JmpONxlXxw58zAlZa8CD9HjUrIceauOep
	 Ci0cuplgYyNQXPxuWarW+oq/qIv3SO05sCGhOrqJNAt+XS/U77qwVNo5vWj8R5aogaypf
	 VUVEztyYAUMFmaqm+joXKcdtyccADCH636vImHwnknaASY23kGN5dAd6y3x237Etyxls9
	 KBDfNEKmMqSBnYb5qVtjjvs764Wyy88PtBS83xhjWdjmahfZij6obacyeNP8OWNTPYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f1a3dlg2wAhkp4GHRpLf4zb3znPrRpntQNygkswZzM0=;
	b=5c7RPidQGqrxrE9Y0HHn5qM+vDkPeKM8IVUzeCtzqzuRDWpY+PeVdq6yzORvbUWvNrFt
	 Tg9z6ItS0oBYXgowJRYzyeXVozgh+BYtlvFWmC1QZRZMz7Tt1GpNTyKjT2DSSFjEMcgWt
	 gpJMMJt0j5ovQFiGjCU3PCTHqycNHxsGUstZnNuLMUu0R8Vtk7H/fGlBGD8MLg8Q/fHBG
	 sXFHY9fIQla9b030Ruzq58wuLZUxM5esHgIfuhwI3yC4OMp6tUsTPxPf9toxj5oc+5Mwr
	 lUSORJi5rJS+oE+bpiYCyPnW6EG28CiquakAL0e2uTqrh+3khV8vH19iY/WiVl3srDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcCQb6kO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE12606A330
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 21:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcCQb6kO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796678150;
	b=0biZiWFR8bv3z94eFUHy7a49jT/+ZoLEFxPYbaqkrHqk2gWnp1Tor7kW1ruGaVliCCvZ
	 InD9NqXEPGBO9nZbhdQnZ4NhOczWJxIQfnH/M/GyRX4PUvFXCjW9wQeoWVT58c5o4vCMZ
	 Ws0rTCzC2A6WRvkzJ2ubN3YNvdRekKN378crGJ1RUqDIJBeFUB0dxjlvs4CPhxCobDidv
	 1g5RSOYcNAS0JatnGkzOqhfRmzW5wjWb+VUpip9QzvEhqyAeIx19lIJfnCH23Fib7KCmV
	 pXm+ZctekFec4lJUv5vSAcOk9XsQk5TTdkXS0wqadie6r1ILRzwLEwKfjOj93TXbhkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796678150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f1a3dlg2wAhkp4GHRpLf4zb3znPrRpntQNygkswZzM0=;
	b=VCV316bHTJCQJS5eLLlSlIyFyZgHje9ALZEghiSi7mQh0ucH+d+KNS2Jf3wapYbF4eWq
	 gKiiQmKu5D3TmIDIJGxxE8kFDCdxGrUr53dd+5LdO3iWrQTs3lpGLP8NTex2dLtrYG1Ni
	 HZtVQLKuRAaXqZ1H9j3IyQrCHno15Aki5PInIK71EccOBUA++ybQqyg4nOt5HiTSqRkiO
	 RBwJ3E82YZMoUUmGz85KzmVqlN7u0sYohJnNLJAD6jWi8k2SOw/SdM6BVL3gcBj1lcink
	 tiXTwVcvJxTl2sasQ5KO87FYZRtt+h/aziiu6NQVgzytvCyu6dLSk6J6ZZaz3gzXm0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FF0E1F00A04;
	Mon,  7 Dec 2026 21:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678150;
	bh=f1a3dlg2wAhkp4GHRpLf4zb3znPrRpntQNygkswZzM0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZcCQb6kOgAfr/hQuo3gj3JcAb+eudkqWhVTeOCQFcZWzVQqLkVR/6td8l1jL9yY5R
	 ZXy+gbEBRpZd2deWhHwfx1La7RlHBXgyEOfdbLKadJv4OW1J6agSGUsu0dYE1hRu7U
	 0wbrzckKfJVsWSl49q65Qo6ZKdP44m0iEnfTAuLuFBWROnQAPpT92sZP3P8QsUiB2/
	 cpGPL40G1Bd8KLMZtTmh9mnOVOTBxToNpjFhgsCnTtA7zRWKgRQLxtoFGnu1Obu9N/
	 vXoYuu69sUpacpJVqr9lOUUl7/vsWLZyCF1tvIhQNPKtOqhlQpOGaPHAhtJqX9DtDJ
	 kJSwjVLoHm9jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A107E50F18;
	Mon,  7 Dec 2026 21:15:49 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 07 Dec 2026 15:15:50 -0600
Subject: [PATCH v2 2/2] iio: pressure: hp206c: Use a fixed name for the IIO
 device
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
Message-Id: <20261207-kbug-l2432-v2-2-bc28f39879f9@illinois.edu>
References: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
In-Reply-To: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
 Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796678148; l=1288;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=TZo/XOHS7Sc7jmZCFAxgLL1Qy+hy9XLPe68VMQwBEVo=;
 b=4vEXw3wGijFz4zYKPCJfXXFuB4DLzHRSDOc5USUkzYj8mwOuU15D93SU+hx9cZk0CjU+AwGU+
 ijE0QMEHUbMBnvY0vj+ELnZfcPAtKZdu69u1xJ92b9dYkPfi+yG9krn
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

hp206c_probe() takes the IIO device name from the I2C id table entry
returned by i2c_client_get_device_id(). The driver supports a single
chip, so use the fixed name "hp206c" instead and drop the lookup, which
would return NULL for a client that matches no table entry.

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/pressure/hp206c.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/hp206c.c b/drivers/iio/pressure/hp206c.c
index e8e4ccaef859..1f306d271df9 100644
--- a/drivers/iio/pressure/hp206c.c
+++ b/drivers/iio/pressure/hp206c.c
@@ -353,7 +353,6 @@ static const struct iio_info hp206c_info = {
 
 static int hp206c_probe(struct i2c_client *client)
 {
-	const struct i2c_device_id *id = i2c_client_get_device_id(client);
 	struct iio_dev *indio_dev;
 	struct hp206c_data *data;
 	int ret;
@@ -376,7 +375,7 @@ static int hp206c_probe(struct i2c_client *client)
 	mutex_init(&data->mutex);
 
 	indio_dev->info = &hp206c_info;
-	indio_dev->name = id->name;
+	indio_dev->name = "hp206c";
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = hp206c_channels;
 	indio_dev->num_channels = ARRAY_SIZE(hp206c_channels);

-- 
2.54.0


