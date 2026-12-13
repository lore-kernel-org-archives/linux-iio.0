Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205784;
	b=xgJqfcLIbQwMKNOwjjKfGKcE6XATVFw7sugLrKa995JzgZ+ef4NrGgB9Du+6DclVvLgb
	 kk4hlles7drCLW1L2bUfVfCJxcZaXuA/C7JJcilUKejo1nCEOkziNcaqklaYcpUQKs/Wq
	 cCouZhaF0OQJ2JPDNC1+efrS4EW+xCHHflfHezy4FWR1zK67/ktbe2wxut2QHbr2gE23X
	 90D+vbgosjzkqKjD5KUhjoTgHHsyzCzxhy38T5aqmVlWZMOl57ym2fxiHRcXmWZv8iXdP
	 SKZPmNg58VKW03Y97VsV5t+qbNp/DxdN6D/BXQ5HiVjfcbhrYLNMTt+v9ZlzyH/SYWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nOZ2qajoQvIpiNfYBWOdoo1lITEeLXJ4OZVVdIuIYok=;
	b=bT41uXadWtgbEin6UzhozLj40I+vy3NlNlDpOMy+4/9cC4dNLWYw9yqsv/rjbwBI9kbd
	 Mkl/ykcAPSICTOgKOgmHUbnXDEH4zhnQdAW7pchaDUPhAAXVd5y+xE3SV0E1+UaC+vnMk
	 LMPmoEjquA7h9VJwPaIOJkfeBWmqQH9WcQ+nog4opCK10C0pQga+p8br0mQcQgAoXKfW/
	 0QqESleenGxzx1ET4tDJ4YOmFMmiHx8Z01PHJ6YL/pT9CI5rTUXQu+Zn/AVnK8ZbapGmf
	 IXXWv3rlLVfCjXNhmAcjOChTsLi1N9Gg1Cr7LlEyluNOjN8we9nLqW9srvC4LBvZZkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vg2w8UuC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F8D606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vg2w8UuC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205784;
	b=TOi1yoxbtuslpg3aXn/AG9YjdY/5WEUop8A1assqSbhyGvlgfuIb55JdMmWdqgOeY8D0
	 TkmAxas79jCKSV5rEuQu0oRnZ/gKBEgQCIh7MysnNA+ZngPt/mX5ma4z7Tml5waeNgOHJ
	 YwqykNXJSjbn8D8v+dB2NBI6syoB1dMabDAJF/QUeouHCWB7H/BGfhgoeBtvqPdYXRdFa
	 vgwWlWSfcFgoaoz0kxFg2uqzI8ufNg6vO6yt35rO1Kp3kn7jFUoSzMamFGSc2HWyo2qay
	 nb4jxECih1qZBHhxdl+n6JxNQTKmyxeXwL3o3LYzABhrM8US9nCaqmyQ1YmFb+D1T0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nOZ2qajoQvIpiNfYBWOdoo1lITEeLXJ4OZVVdIuIYok=;
	b=Lzmt7uGSoASe/YskokrsYpgdcoyTdD4LfTbsEtXijBfrwjD2Chp9dU4gljpReFH4ilyx
	 YGabhYwz+qeyOyktnGOIjep5kE8oGie6zdq9VdB4qGFyc/CDqEK8o1s9M8V6T9kbijF5q
	 hC/U5/YqG8pU1i9BOfdMLYHbQsUvyA5t0FyP+u+6VpgvHqECg+CyKYc1NyqTMamnjk2KY
	 BEnAgyeVc072uBKS2CEcSynBn5fuzzh495V7oNQpn8EgxVP0V82IZElMhUMLi62lOgC5p
	 6soGlg8s/hgY/FgwduG9tb+g+HnTmEWyONNKGtEo7g9Sqd0QY6d4telks1MhexjhDBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A4D41F01562;
	Sun, 13 Dec 2026 23:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205784;
	bh=nOZ2qajoQvIpiNfYBWOdoo1lITEeLXJ4OZVVdIuIYok=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Vg2w8UuCUu0FNgrm6ffN94TA0/HIz2nebXoBTj4kzAepu8HcpsdGuPQn/LIvBw0i7
	 BZ9fO8JUPT5GisPn7evO3lxCOx9QyV8U3dVXbDyEnEA/dVubWmVnP+LUyUyPIxJyLe
	 neottu3l9f/wP4FVi/WQqtKg5laywBXIV7JJ+oo6BoTuKtEzEIe/XY+uQPBOdsqlzB
	 jbeKJneLmX5gpcuKJKhyMwg8Ps56q+Aiyf/MeZ1W1oGwh/QVBksgZRuZp5z7k17OoG
	 VxPTBx/MeLaKxO1YJdTMBD9xZrhJprQsarULLBhoKX9kKj3Cx6HIFI5Iot1xuR5EsG
	 WesfJMkpiq6GA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0FE653781;
	Sun, 13 Dec 2026 23:49:43 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 17:49:44 -0600
Subject: [PATCH] iio: temperature: mlx90635: Reject zero emissivity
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
Message-Id: <20261213-kbug-l2491b-v1-1-648cc6fcc0c0@illinois.edu>
X-B4-Tracking: v=1; b=H4sIABcvH2sC/yXMQQ5AMBBA0avIrDXREglXEQvtDAYpaRFJ4+6K5
 Vv8H8CTY/JQJwEcnex5tREyTcCMnR1IMEaDylQplczFrI9BLKqopBY9YoeYFwa1gVhsjnq+vlv
 T/vaHnsjs7wLu+wGvtVpGbwAAAA==
X-Change-ID: 20261213-kbug-l2491b-fddadd34cdbc
To: Crt Mori <cmo@melexis.com>, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205783; l=1755;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=m2zrz4Eytyp5tn4toFKDDCd11no8n5/UBEGwNID6SAU=;
 b=DjFj/6t4hyvL5umyr1SIUUthWoL3qoThiD+sPsaCD5jy/S1UsI1MLBITjIu1ILnqP3HEpTgq6
 ZrAwsymGO3jDPYOuGHN6dVugRc25EQjto0xCdV1bZnwUsbkSCx8by6G
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90635_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a value
proportional to the emissivity, so the next object temperature read
triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0.

Found by a static analysis tool.

Fixes: a1d1ba5e1c28 ("iio: temperature: mlx90635 MLX90635 IR Temperature sensor")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/temperature/mlx90635.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/iio/temperature/mlx90635.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/mlx90635.c b/drivers/iio/temperature/mlx90635.c
index 48c760c980f3..1d693bea2cf3 100644
--- a/drivers/iio/temperature/mlx90635.c
+++ b/drivers/iio/temperature/mlx90635.c
@@ -765,9 +765,9 @@ static int mlx90635_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBEMISSIVITY:
-		/* Confirm we are within 0 and 1.0 */
+		/* Confirm we are within 0.001 and 1.0, zero is used as divisor */
 		if (val < 0 || val2 < 0 || val > 1 ||
-		    (val == 1 && val2 != 0))
+		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
 			return -EINVAL;
 		data->emissivity = val * 1000 + val2 / 1000;
 		return 0;

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261213-kbug-l2491b-fddadd34cdbc

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


