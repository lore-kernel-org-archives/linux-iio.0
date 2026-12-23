Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063650;
	b=xIiInmJ0/d/K9Wt0Ga53mmxH2d3B3b411uPhxZHF2I6Gt4TNe3q7jtG8wiygzZ/fp7c4
	 bj5zvO3dEiCuRM80BQ66aAh/93nzdJgy3CENEy9GU1damt4VrTM8Dk8VmYUQvW7xYB2qL
	 IuuTKDs428rolwfbZQ6XGOeUpotcyWUzN6hWK0vihKks91Nb5AQHjZqtMNIy3gFZOK1OI
	 qfNyUCLRIaDdQRvHa4C0JlqqvyRT+rY+vl9hX4vlUUrVt8pDgXLqtMcKSTRLzt6034VvL
	 H054rHtbTtnG9CY86GkLl2BD7O8vFGaa5VdPJ2NVv9REJFtMOmg57rNCi5y+QIHOHIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wQUZBSByang417urPJnyNGDx/7CYGSHZjAQG7g1fIvc=;
	b=IbgQ+hz25C7VzlKdeY+MDgMgBgatk32b3qLnvNUI3fbToJeRC9vHAMKBud37HCr3cmpe
	 AWhWC6Dz0N5KM8J4ppk5/Hn3s+yzEQhXT3DcMh1/1EByaOkRzoME2REEEmgaEb6PCvdPm
	 4+kvoOY9qFG3xApOiB9b+Y2yfFXRcbiZBs9dKId7HNiEsx+Uote/7eUkXs7kwNuwg7Eh9
	 R4EXN16T4uXnZnInHt3gKArLgOHCtELZEJ9pDOqe0K3gVzF5Nz2X1uz2OzrRdtd1IRbSa
	 ll2/+5bMo3Ctbaet4sI8VIh+9EUxY7VIcNkdZhaEEmRKKCY9F8mRRKmN8igDUoS717g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3n72m6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1FD606A33F
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 22:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3n72m6V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798063649;
	b=3cPnXbt/klDP4aF4aV+06b8BbSXbGaWejGfR9jmZr2WimqQi/BD4kaq6kAOLWOqkS+lG
	 LE8w/htN7Z5aA+bzJFdtHvFAZ+5YyQbRq7eC2uieF5ad0zcChEemWv8cia2/Z0GP4tpAN
	 yFAzbT1/LPxnATYhfDDHdyP+Nzg4iDLBK4NcWvAjMCxJcNnwTslWGxrZGWxo1xdhYxEwe
	 cmv5nXKszk4/s8eHvm95nYqCrahU2sQDDPACkf+IruYvqb3gMlV1m0yuIhROQeMBl5saB
	 aUISV6msLGmAnzuTAwBQpOhgFNvpfJrW0dxFPWahO2N6U6q6lpKJ+qBx8ikxmCs7bAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wQUZBSByang417urPJnyNGDx/7CYGSHZjAQG7g1fIvc=;
	b=uDAvpv3JhbJS1qW4mgubLAzidDtPiHWSbvAD+N3LBkuNz5MiSvSyAJhC+lXE7eubv9ho
	 3WQ3QvYW0Fe0COiaLGij4WFJegqK8/8r80gDaXgm/rQHLmL+i21u5Oq6zY1IIgvaquIJA
	 LXKMgWEa7wE2iI6wDjVd/9vYOHeyTE+d6tYsUriKDGadoN1ETHFm27/bUY4E5HVJ8Hs1t
	 7yZv4c2X+/4npazrYOR7UNIhqnZVKjHoPL8z+98aVxGgldGG6XrBEHsBzOO03ISegFaxV
	 EfFEO2XqBfXDwwdPrhIVpIVgFvWeYDQxmdbhFD9vwD3N6gxhezgY4QBVwklxhlSdzUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA7151F01552;
	Wed, 23 Dec 2026 22:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063649;
	bh=wQUZBSByang417urPJnyNGDx/7CYGSHZjAQG7g1fIvc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f3n72m6VJGyYQ+15bN9HS/fdmwtQpu1ea/kQRURZBxDjey7iS7T302jJYHNkonMPQ
	 fZWtuIMApWIztuDKJZE6TyKN/ccUODbaJ4W+bx1AxP7Pv9TMDjcwG+0qTOm/mdRLnA
	 Q5LkrNco79PLBYuKQ47kSlaYcMNWKEC1pBf3WRwU6uj2Xvi9+Z8LEwiVNaPk77RCtL
	 mLvCsaS10tNXs0BDo2xcPkcDmJa/i4OTpITFE8iVbWXFNbiqjzp59gmVNeBa0Tv7hm
	 ItNug5SGZMV83tG/AKSD9CwsAkYZyqA+hfhVuf9+4VE/ApaITukwEgLkapODI2V1Xe
	 90y2P91wKT5yg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 705A957176;
	Wed, 23 Dec 2026 22:07:27 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 16:07:27 -0600
Subject: [PATCH] iio: light: rpr0521: Drop runtime PM reference on enable
 failure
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
Message-Id: <20261223-kbug-l3371-v1-1-d0964f98d107@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAB9GLGsC/yXMTQ5AMBBA4avIrDXpT0q4ilhQg0GQVkUivbti+
 S3eu8GhJXRQJjdYPMnRtkaINAEzNuuAjLpokFxmQkrF5tYPbFEqF0xzbVRnsgJ5ATHYLfZ0fbO
 q/u18O6E53gOE8ADk+9QQbgAAAA==
X-Change-ID: 20261223-kbug-l3371-505c3dc69e09
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Daniel Baluta <daniel.baluta@nxp.com>, 
 linux-iio@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798063647; l=2004;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=fJ8qV2jtLNfyZqHg62p6q0ojxkMLBMKhd+lKfM51E5o=;
 b=QYnvXOc03AvKtTyQZH+jGWgY0ntfjN65wyP9uGloHQkOEhVx74zPqHLEg7CFflsGedx30qoW/
 1Xwj7x9IzyVC7sPJQgXhIxiy6txuzCGYfNjIUcLihqy7Uy4Ks2deX3X
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

rpr0521_set_power_state() returns the error of rpr0521_als_enable() or
rpr0521_pxs_enable() while still holding the runtime PM usage reference
it took, and the callers do not drop it either, so the sensor no longer
runtime suspends. Drop the reference on both error paths.

Found by a static analysis tool.

Fixes: 484c314b90ae ("iio: light: rpr0521 on-off sequence change for CONFIG_PM")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Based on fixes-togreg; conflicts with 1db85726b2e8 in linux-next, which
de-indents the same block. The resolution is the same two puts.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/light/rpr0521.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/iio/light/rpr0521.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/rpr0521.c b/drivers/iio/light/rpr0521.c
index 7d82efc31f3a..4d55fccbe645 100644
--- a/drivers/iio/light/rpr0521.c
+++ b/drivers/iio/light/rpr0521.c
@@ -372,15 +372,19 @@ static int rpr0521_set_power_state(struct rpr0521_data *data, bool on,
 		/* If _resume() was not called, enable measurement now. */
 		if (data->als_ps_need_en) {
 			ret = rpr0521_als_enable(data, RPR0521_MODE_ALS_ENABLE);
-			if (ret)
+			if (ret) {
+				pm_runtime_put_autosuspend(&data->client->dev);
 				return ret;
+			}
 			data->als_ps_need_en = false;
 		}
 
 		if (data->pxs_ps_need_en) {
 			ret = rpr0521_pxs_enable(data, RPR0521_MODE_PXS_ENABLE);
-			if (ret)
+			if (ret) {
+				pm_runtime_put_autosuspend(&data->client->dev);
 				return ret;
+			}
 			data->pxs_ps_need_en = false;
 		}
 	}

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261223-kbug-l3371-505c3dc69e09

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


