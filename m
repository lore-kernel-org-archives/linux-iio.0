Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892970;
	b=0kgXgo4VvqMHdUEMYOYBx1hudVm+RIZrCEhrAjk5Jh7wuKzkUwrJVPITCOWifv94sOyt
	 Fb3It8Cqsr8tS5Bi1I77ZRpD/w79K5rEvXHRNmL3jdOAqPiSebcG0gthJDwJhH0iMV5wC
	 Lb1312z/72hueA9p5Txfs0EWQNNN4oT2cGiHhOJ3aJL9Mb6IfmFloZPy7/Z1OccZ6NofQ
	 d0xHgyeAQF9i+Q4SbA/l46qG/Nm2N2AjGAdOPQ66+vBFPLXv3fpbWRiPxEe4xiRtuvaQg
	 a2VX6DFfABCou1SLE4J3PJsNhqA2RVohz2VMuAc4/KwtJ2WIyfFqSgXCY10HR1tu5sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqD2Hj2taRRVcMYxVmJESFrSdYokcvVgHWb8iD1S0Og=;
	b=YA2yI5gCg06i8Dkp+aycGmjgJmEGVp7yp6q0YSiiTwGXF2RRCTZO1KyWoY0B0Gb6QuT7
	 HAXuR8EsRL2J0RNJm5E2ZaqToRXmMU00XctwK1i88UjdMMItiVz0sLheYQG0H6P1sBdju
	 SL7gR4vRHPqc/N6vHuDUL4KCG8ViHGE+UQG7H4vr0Vu/SXIkaO6vdxHrA0Mlr+WRoZX0Z
	 Nh9T79dfN/RPhZk5nAifjD/jXR1F+AdTCkKBJbOyWexLTSJF9Ysa8meVpdTmURngt36kd
	 2XsdK/Pbp8NdBiDhwtXZxZDGhHlODFKFF3UKJVV961f8y1hYYlBUBTmfxluEulABNUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5b5q2mh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EEE606A31A
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 22:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5b5q2mh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892970;
	b=i5Ily6S579EBRC7e+kpcB9R+vmjZY3Auva8V3GqZARyUSzA46ChSYUsMzxRULH0GHwUz
	 zk9LWnSVXXbixRCfHzpA8nCzJE4t2XyubCO89w/+xk1y5+IMPPwpizpziLzTSI9RMWea4
	 USdD/2UP2vmF12Zycyyh+RSwM1zXbdsT2IwKM+I6ELp/9KZxhEmY1XWJ6KTG6/MNOzlya
	 lWkUoW3MaKOZZUGs/H4l87XPk6nVV4LKHsh6iNRMzSouJqyPd5FV6jai/sJ1dqa7pOH6c
	 Fg0TDPommsjzt+np1pyIToYUngnB6aiB7fqahx5/6qXDs7pWAHGnFXi+PPqA2nny52g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqD2Hj2taRRVcMYxVmJESFrSdYokcvVgHWb8iD1S0Og=;
	b=fOHwpfJgNMTL0v/Xcq7USAi/Tx3S4SC5vNeP3FNOFtr72/aNtFVAHpkV+x5cNOwp7Wzx
	 obyJRf+rdn90XtGtBQFmVrVnC1POFWDGFCXYyI9/SVpnGez/kcWepEslcHC9FqArO6FpE
	 gbRnVKtarbGJqWDS0lpxg1u3tYsZInTtobGmuypXoIvIo23c+P9+2OZZDfAxcSaSvfRwa
	 r6W9wsiq+5EMkHt+qeZAr/50fZbuROexcA7Zg7Y7+fYO22WU80Yb979HykDBbIvGtYhb3
	 cu95rEFkr13QszEZCpk4/+b5trefZCfsi1TMncCzf96F5miZTeZDNBuBNZB8UkR5XKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 834981F000DD;
	Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892970;
	bh=sqD2Hj2taRRVcMYxVmJESFrSdYokcvVgHWb8iD1S0Og=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U5b5q2mhFESJeFKAYPQ7FUejkHzasHh007bSXP3xY6s+Y3MDkSoO9JAeBOtvfvoTh
	 yPmx3d8/7WJNhjfnCt48VbvIBpXpdeoLR9UWBHPGSsL/Y3FetoJIZeWkA1cXBQTH+u
	 gYOgUkQYMCojr7JhhEZS2dyBO2vyeUbAeXTayC7vYELgjLNnxMKb0zABFQmlBsVOiG
	 N2xqN7FxeT1VTLuzItPVCsxvaJ1XXdaAfDj8Pi4tLkDh0d4s2PfNPM4hPck1DXK2CD
	 jzslAx3W82pbV5Rfmi73n9aSPLNzFG0t0mTrupcbbFVFWWomoQvejIzeRO2qRtK7kt
	 zjrYhtf0x48Wg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 149C1564EB;
	Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:49 -0600
Subject: [PATCH v3 1/2] iio: temperature: mlx90632: Reject zero emissivity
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
Message-Id: <20261221-kbug-l2491-v3-1-b059ea89621c@illinois.edu>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
In-Reply-To: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892968; l=1939;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=nyXRpo9EizP2xpcZB0Toz3taqoKe27puxOfXBPvbCrw=;
 b=zpkBvI+14RPm5SgSDALGc0Ukj3qVZD8DQN9+iOKdiWE0J2pd4+1bAjEVwRSNuNM0BiA7ZATvm
 JJSsbbULMQHB1YJJD5R/l+YBsdjnvtwJxiUQyKlKK/RuJ2Lr7MGPNGI
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90632_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a
value proportional to the emissivity, so the next object temperature
read triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0, and return -ERANGE
for positive out-of-range values.

Fixes: c87742abfc80 ("iio: temperature: Adding support for MLX90632")
Acked-by: Crt Mori <cmo@melexis.com>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/temperature/mlx90632.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/temperature/mlx90632.c b/drivers/iio/temperature/mlx90632.c
index 74ae36f74e8b..670cccde723a 100644
--- a/drivers/iio/temperature/mlx90632.c
+++ b/drivers/iio/temperature/mlx90632.c
@@ -143,7 +143,7 @@
  * @client: I2C client of the device
  * @lock: Internal mutex for multiple reads for single measurement
  * @regmap: Regmap of the device
- * @emissivity: Object emissivity from 0 to 1000 where 1000 = 1.
+ * @emissivity: Object emissivity from 1 to 1000 where 1000 = 1.
  * @mtyp: Measurement type physical sensor configuration for extended range
  *        calculations
  * @object_ambient_temperature: Ambient temperature at object (might differ of
@@ -1058,10 +1058,14 @@ static int mlx90632_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBEMISSIVITY:
-		/* Confirm we are within 0 and 1.0 */
-		if (val < 0 || val2 < 0 || val > 1 ||
-		    (val == 1 && val2 != 0))
+		/* Accept only positive values */
+		if (val < 0 || val2 < 0)
 			return -EINVAL;
+
+		/* Confirm we are within 0.001 and 1.0 */
+		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
+			return -ERANGE;
+
 		data->emissivity = val * 1000 + val2 / 1000;
 		return 0;
 	case IIO_CHAN_INFO_CALIBAMBIENT:

-- 
2.56.1


