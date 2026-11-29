Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986426;
	b=ZV4NeSpEv2hx/Vfs7Fwvx7vMP/exbmZxsQURI9Rxe98HYz62P0DieqFJ3AbMAG6aTEKu
	 trtdkEhfBqeMjp0yUefaC+XwVbQV4YNyJQ05mUvEUyVmyqr19Jlc2HP/u+xnuSga4/dvw
	 K256H+hySwkLsbx2aNEy4z/gl8JNeQYDtEoF4OsMg8UMFvlFjTA1ZRW8gGIpQGgoGDlWg
	 mmZXYqEehx4Rp1tcyWCrM5vNJYWC94rgJQIU5zm7mmIp7R4VDwoaQ4b5tHMV2jciuMSx9
	 KuZ7CcZDQFUp83UgZYpdCGdtG9j8XQFsTa36zvg1y9Qw4WW3CskjOKCzk2TPnVvCeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986426;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M9W4RcwXSGVTfahsN8Hdg6zrvOZhSrIR5dfucEX/YOQ=;
	b=C6msWmrLr0uKoxinQobbk5A2XbrJyb/50HuCrKIPsQIvjeJggAS0k2Bi3+9ShO/VfgrD
	 BUK89YxI8F8pkf2G1wXohMPjL9J0/djjKab33QDlFN1yZ9394ggibgDXPO3nB0ZZKjgkF
	 zfyhE0wF0DY6fvvG/CTe14qIDocaxgxc80xHWJxuk3jTHDiCXQ83lnXVHgv3KTch5b6pJ
	 h5hAaVUZ2LhMzJLnEQn2WiBRa37T+lpqQXHt+vGhEGkuxiPwnlGy6+f5wkOD4STy8p43b
	 iXIxfquBIuwqyHSp4eJW2fOBjZJxei0TR8rms34m1IFoTO7NGsfBiLA2lFVHDzW18wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nnq4ufOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F94B606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nnq4ufOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859491F0089A;
	Sun, 29 Nov 2026 21:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986426;
	bh=M9W4RcwXSGVTfahsN8Hdg6zrvOZhSrIR5dfucEX/YOQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nnq4ufOTtvwPb95bBabaSY46ZI8PAwUG6EQD0HmtVS/rbqDRymDlXB8scoMrYFfmV
	 KgSHRrSl7oH8BvSB9seMecw5zn+rEpDpw17+QEBnWpVYq2rHk4RiH+5FUK4e2vjhrl
	 DxFsIv5RzHomzuTBjqMoyOz0nBLwQ0C72OEclDQthkvU+AR5659/qRsgUTF3aFHuLF
	 RK2bRV3eUtjh130DAaN/uMcC54rIcBFiBjptOnjAY8F5g03huCaqCVAvdRRbZYm1l5
	 fp58b9r2pdCypTWqGKioleH4QmeyniAw1usc+MUCCmYweqwf3k6SePxz54m6EvpSIo
	 dKLZBiAiFQDmQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:16 +0000
Subject: [PATCH 05/25] iio: adc: ti-adc084s021: don't push stale data if
 the conversion fails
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
Message-Id: <20261129-messing-fixes3323-v1-5-f01aa73aa628@oss.qualcomm.com>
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
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1380;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=b26qV1ZnSDfvhTRRZp6RSq68XqmvxgLcF1t+eYSfq+I=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZUWlBKggUh9vT4elSt73/AbObquMQI2LoM
 hFBOUugx0eJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiBQ4EACmvZ/kkn3USWiUXhaaveS6Rs994fWGyvvkzg/N2c2lXXm
 g2AStWfHB0NHX57YDk+te+VuHvYXsy55yKxLwygm4cq4PmqVsNp21ZW3eLcxwlOzcJ8j2J0Gc8C
 WIqPBOAnwsxvFjoPxG5ioiWElg+09H6Kt6N/IMQJlrQzcdCLkI+qwxPbyC0zmyefLUkQ1M1LdIi
 RurIjYSkT0+F8hgtQEUZp40XUrSl+E58lmez4J7+fuoFO+tKespdcB6k1b8YWyOq5BFIdFGQixf
 LrPySPVf8Y+0wgKfVsgxNRuNqTHD46YeK9kaoQebFLUihCA/m+AkzPHbF7fY2fXXG0MCONjiBUL
 3V5RWKGE2KFEgNub54Vxersmcje1wfnbeSTlEFsUp7vWuwq60wR033YRC2qg7mIkIe/ZGiiHyTv
 6Io1pvKKvWVuyfcntn0BmSM17Yx/dujzTaP9EW6gDg5GpenwEIAezu2MSyBgfLoDKpO9nEi2JKj
 oJ40p/874exlsXU+nox0zSpkMWoizl1lAtX0q3tCyPIZIgktsuVq6/DEAQuIH1KNhFG9mMGenE+
 +ZygEhF7iPldfhkwzUcrEGUHWwkFPHAOlw+k9MRtqmmSrxxef251rRUbD0vTTXS7jyL8IT1HTZb
 /3pQZbOUFC4GABV1rW+ANjy6SO/t79Apx1FJxCw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

If the SPI transfer fails, the trigger handler logs an error but still
pushes the scan buffer, which then holds the data from the previous
scan. Return without pushing anything instead.

Whilst repeated data may not be a signfiicant problem, avoiding this
also avoids potential edge cases around reconfiguration of the scan.

Fixes: 3691e5a69449 ("iio: adc: add driver for the ti-adc084s021 chip")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found by LLM during a larger rework.
---
 drivers/iio/adc/ti-adc084s021.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-adc084s021.c b/drivers/iio/adc/ti-adc084s021.c
index cf2f6ee59411..b34b115af956 100644
--- a/drivers/iio/adc/ti-adc084s021.c
+++ b/drivers/iio/adc/ti-adc084s021.c
@@ -147,11 +147,14 @@ static irqreturn_t adc084s021_buffer_trigger_handler(int irq, void *pollfunc)
 
 	mutex_lock(&adc->lock);
 
-	if (adc084s021_adc_conversion(adc, adc->scan.channels) < 0)
+	if (adc084s021_adc_conversion(adc, adc->scan.channels) < 0) {
 		dev_err(&adc->spi->dev, "Failed to read data\n");
+		goto out_unlock;
+	}
 
 	iio_push_to_buffers_with_ts(indio_dev, &adc->scan, sizeof(adc->scan),
 				    iio_get_time_ns(indio_dev));
+out_unlock:
 	mutex_unlock(&adc->lock);
 	iio_trigger_notify_done(indio_dev->trig);
 

-- 
2.56.1

