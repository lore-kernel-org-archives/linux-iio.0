Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986444;
	b=AkUDrXl+EyAFADYkg8I5/qaYlXn7hZHA1EDW1onpiUSfURxQXKkjWbHkSweO2A5c84/F
	 RaPe8lD/2Eg10ar/FwdnD49GgIzvIe99o+HEFpa80wBkOl+cVNCBTy5HbNwpAJcTIXl62
	 MPYdpDteJQOGrY4j/69dX0/CxeGiIzsgqTF9wmjjoG0loG8KDYuD6WboOXrsdkqU2KVSF
	 vNxevT7T1CJ8wj1egQZQrRSCnkUasI+ZuMdGRSi7y/laCp47tIVYV6Y0NhLGPJstiQ1ev
	 n5dPFKurswmyh6NCXauysLP9QJ1w3btMLrzAwxgXcrHwLpfgQyxpNoeBYKLLGBgjXkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986444;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N1bgnu69yw9vdm8HZUXrakcG1A6q7GVS7DWX1DwPXgk=;
	b=ThXqh/VfhszpZ5b7wtAYildqqhKyojW+7N0a0jzVBP9biusBgAWz5GZottLdcgd+Y0MN
	 MHSMVHoB9VTweu03L7zRMHG19TRG/Zv5E+VM5wxadISd3c1YFebT81er5HSOdVsThNENC
	 +91yuOTVr/60SKmDRmR5g3JaVGqpMGqs8VtGkX+eF0Zk8SKCUfZ0CClueompSFSk3JdRz
	 rZwW29Q9H4AbsgZa0zhWArPp3W7oyQWHwgcn6IRrpvghA+Dmryo7GlswwjwQZKtYG6gYO
	 ytOCX2iwvzi9lnz6tEMhwd4Vwm2x7CeemqhsHlSwtKvXkZmwg9LQ5QamTidJuHLdGAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SScxnRpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E875B606A31C;
	Sun, 29 Nov 2026 21:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SScxnRpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076F91F00898;
	Sun, 29 Nov 2026 21:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986443;
	bh=N1bgnu69yw9vdm8HZUXrakcG1A6q7GVS7DWX1DwPXgk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SScxnRpP1JzbWyQjKhUVzfFJjwO74OpSiejVGhrsnEHCf6aa5jhyiDlTnURDWiJu5
	 Bh+tVZ+fxFzvWDuFFSXSvhiNWIwlKaj/MYu0XcMpKDWlxfDs39hRu7U6g/EA5ULJwB
	 MgrBh7opWlvLuQGpx0jKvvgzmnHtjKhxGjKkPZ9UwkM9ZU6FVPzGYiTT7SWeqXBvpk
	 rkLYCOyWRSPn3DQyV3aqFx0sG9tFCD0dLq6lb3pHJ1yIM1KyOUEIdvPypVtGGfFwW4
	 Ghy9t13By/fM/gZJEv0YvFukUftxAYOmz32k/TggRQ3TjPoOoieGkPjYw4tMYaiurQ
	 Ett3n52gMFC5g==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:19 +0000
Subject: [PATCH 08/25] iio: adc: ti-ads8688: take the lock in the trigger
 handler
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
Message-Id: <20261129-messing-fixes3323-v1-8-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1343;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=rgLEV+UeUgGT4MJnT/j58NPzHad8kc5Mut4aFHpUK8Q=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPaI/Myk80oPU/M9JotpnenZa9WOH44+imY7
 Z+/N2SvJwqJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiGB2EACSHW1Hec0EWKxYspxY6JeP6aYUmAybIkdM/QxqbdJdZDN
 9RUfM/1gTVGvaFC1r26N3dhw4Fikn5HRCx45Nr4aLigXz3mCQKc8at6FYSCp6mf6Kfv/NSopnbl
 MrEtNuS/slkbRb0RDRhQjMJiOdZ7SBZvGHilcXMZkO48yq2tcOdm1FDzg53YwAoCB6p+uIa0/Fb
 R5SYDESFC4nwr8RAcl1FatO96SP8XQgicYgKMXjVWdsJmgZeSu5lR5ny+EoEmXTe0RUzJuBwUEj
 A6M2yT68nDZjpSWjx6aqinHn0Z368ZKKphl0rdlPu2WDHNL60TJ6OhHirdBSL60rBvGh1Bi9DeR
 u3CKaKRWdGuRjhV4eoekDtDjHD+MW6FcYekI0URVOWVHlneMp46emWtwURaBmyoupzr2eCcdDr1
 qSGUNFZr8IhA4JtyMsf3ketttmQDcjnfngxcrQEbI7VonOyQsH1bl9j7q0QzChs8XY9YM4nG3Tn
 K0TaL3Mxh7tyqvaNe+wcQac0i0JHN5Zh/fihEOj6gVDtfNBL7umlkzWCM/EKpLxDRmbq1dNU1IW
 heDsmsdvW/0K6SLUxjFI77sch8xs0ngGaQXhjpvowuciRz/H35yrrQ4DgTV0U/Nfdp9FPOT/l76
 es2DY0y5BhDkclppoK1I8OeHiy/3+CQs7fULD8A==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The SPI transfer buffers in struct ads8688_state are shared between all
accesses to the device. The lock must be held to protect that shared
data.

Fixes: 2a86487786b5 ("iio: adc: ti-ads8688: add trigger and buffer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ti-ads8688.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/ti-ads8688.c b/drivers/iio/adc/ti-ads8688.c
index 5702b814b940..1e51cc7853b7 100644
--- a/drivers/iio/adc/ti-ads8688.c
+++ b/drivers/iio/adc/ti-ads8688.c
@@ -376,11 +376,13 @@ static irqreturn_t ads8688_trigger_handler(int irq, void *p)
 {
 	struct iio_poll_func *pf = p;
 	struct iio_dev *indio_dev = pf->indio_dev;
+	struct ads8688_state *st = iio_priv(indio_dev);
 	/* Ensure naturally aligned timestamp */
 	u16 buffer[ADS8688_MAX_CHANNELS + sizeof(s64)/sizeof(u16)] __aligned(8) = { };
 	int i, j = 0;
 	int ret;
 
+	mutex_lock(&st->lock);
 	iio_for_each_active_channel(indio_dev, i) {
 		ret = ads8688_read(indio_dev, i);
 		if (ret < 0)
@@ -394,6 +396,7 @@ static irqreturn_t ads8688_trigger_handler(int irq, void *p)
 				    iio_get_time_ns(indio_dev));
 
 out:
+	mutex_unlock(&st->lock);
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

-- 
2.56.1

