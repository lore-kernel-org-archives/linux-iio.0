Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986416;
	b=rKWIqrNWeQZ9mrzz69H1PhdL5bHr6oeKvrF8bxzbM4aMCQx/LcChL1II1KOobmgLtGWd
	 gFIz5GztQLavt+xTxWE3bIhIwZ+UyMEs1dDD9FG4+qWxh5fSd4453GaejwQjtVT1untPD
	 Sy4cLTzZoQwJzm7Pe+M2EeChCUQkUkYcJ5wd+Qw1ZyBuN16DY4SQyK0ZD96yxwg8K0hP+
	 7PN+ZkDWDEohyLCdYk5/fkaWh8SkL4uEbycTSXX6ej0USRAG/8sORYp/zWeUXoON5bLYp
	 KWKK9Zjexaq4tfAMldJAAG2e1IzFwVwxnAu3EdTaSDS9gJ7qFozKeclc2ArA9+v4+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986416;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lTlDnZXUrYGJT9dP+5LSx550Ur0+23N7sfhLg26TRSk=;
	b=fqgsTFa7R7VmhbQGFddHEGrt3Hyu+o9sBo6kJtexoarjHu4AIoZhvn7YrEbhpeQygSYW
	 kIbeBrzB2IJ7WTp6xvAD0qDz9yU4imz7ap8DbqRFJuiQdMpHRXjrCdqqRL8t77Hx80J0k
	 5HZXktG/F39SDGbhwVPxbhAI9tyb4Onh1sYOdmZcR2apdd5J9G1+rllrGr7DG5vGc0icZ
	 /NcfwnxHY9soTkuJYjN34ABSzAQSiqWcNppcRcnkrAlF1J0vUIVqg4EzyGgk98JsmcSVA
	 BfC6lRWLDg0LgChOO5ZkNEu8+4VeMzVgLb3Gh7iqhm+MCuXAnPK4O9YS6xrx/996Rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CgY/mu73";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D27606A325
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgY/mu73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3844D1F00896;
	Sun, 29 Nov 2026 21:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986415;
	bh=lTlDnZXUrYGJT9dP+5LSx550Ur0+23N7sfhLg26TRSk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CgY/mu73e1Kx0LlMKwSk1rIb+dS40Uf1NENmMGPzi2zV4JW4LUWtLModksYRXyjrc
	 n14pviVrYtp+gJd8l9v4Yf43MMElJC3NcK5ZkOtyghgJ23RcLBFq/6kNo5tFFZTwo2
	 7Cv93TCMnXY2gUzgTOXHTCm1UktmRKVc5QBke3B2d3zmPGBpAYaoFKnh9OOv9hueht
	 b/IZ9Ka82MlN8LaNwTXqxfGy5RtRWi0bT3VSjtdR7aUgDRkpdShK8o5qSKEnF01IcI
	 krdnPWCElTD64z24/r/mSqRUeziKtoJYCQs5tBwHwG13QEVAZ2ZLm/+pSTLCTulz52
	 WBkfB+IkHyGXA==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:14 +0000
Subject: [PATCH 03/25] iio: light: vl6180: notify trigger when reading data
 fails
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
Message-Id: <20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=8bvxaPBtNfv1wW60KI3B2bBF/TB96As36QYnKDkJiCY=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZ5YxEk3d5Mx3WcW1e8kKy7LStmNtHoKmKO
 7scgbmz5+WJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiIyNEACWY/JPjkAftvOYxHp9YQmGkDWVzUidiNvALy6lPm1cM5o
 G+Vzj97zLN7QHJ5ubRvK62g76Zzl3dzTJlll2i+lQx1OMCKKLz9sbMleuofTiMR0vjx7aSVhK8m
 xaT1uktiTxgKrzI4XC0JeGuj886+SUAjvzfhZWRpPcNCXgNz1/993JgrCArGhKGcJ4fAn6Syv20
 ap61zSPtwlcx4AeLX01hMDnQSg1vQl2d3RllK1/3M3atohMpJGm5eDo6b4457U3oQ/j91pUGaXh
 BDZylMg4gSAQRpGFr/DUuE+m+58Ic9G8/6lCR7Hz99n3FJCtTv4hZD8ZzrubjhC1H65cKMB8dGY
 eZKskfGKELgc7CjgxGpHTCbD/vPkrLInofDU/agpozGAuGeNtYqEpIg7DhR+exRzUdVP3FVqTXe
 1TRKu0ytbzoK3yTe6BahGS2VL1ORB9DFw9osEUlD4L9uadRX1CdAfxOepCGV96WGX+KdhOaVQBE
 ciunKRaKM0bIgWiJ2PbPkMQFp10iiKCwryYlrNlginLszTKDOxWxJSZXGNomDh16w1P1h/HDegV
 xg98nzIYfe+jXzpNK1QOPaYIhn1lAytzWl9wd3uTfRoBR+M8vEBHk6Rpi4jjy0iXYVGUVdZW96W
 dHc7T1Bl8nl5TmFq1yYBr+IjVVtFBAZ5y5DyOew==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

If reading a channel value fails, vl6180_trigger_handler() returns
IRQ_HANDLED without calling iio_trigger_notify_done(). The trigger's
use count is then never decremented, so the trigger does not fire again
and buffered capture stops.

Jump to the end of the handler instead, so the trigger is notified and,
as on a successful read, the interrupt flag is cleared.

Fixes: eeebe3937cfc ("iio: light: vl6180: Add support for Continuous Mode")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---

Found by an LLM whilst doing a larger rework.  Part of that was looking
at consistency of return values.  If we claim to have handled the interrupt
the state should be maintained to match that even if no data was pushed.
---
 drivers/iio/light/vl6180.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/vl6180.c b/drivers/iio/light/vl6180.c
index 249d383b5292..9aebc970f007 100644
--- a/drivers/iio/light/vl6180.c
+++ b/drivers/iio/light/vl6180.c
@@ -556,13 +556,14 @@ static irqreturn_t vl6180_trigger_handler(int irq, void *priv)
 		if (ret < 0) {
 			dev_err(&data->client->dev,
 				"failed to read from value regs: %d\n", ret);
-			return IRQ_HANDLED;
+			goto done;
 		}
 
 		scan.chan[i++] = ret;
 	}
 
 	iio_push_to_buffers_with_ts(indio_dev, &scan, sizeof(scan), time_ns);
+done:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	/* Clear the interrupt flag after data read */

-- 
2.56.1

