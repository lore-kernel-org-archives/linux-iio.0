Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892970;
	b=Pma+KHIT9JsOLSfc5+zg+QBU/TCPG+kuDwahV+Zouj52f8iTP/6Mf12f5bZxZK8yCAym
	 ktIfZrCbL/pkfFvBO2v6Bil9pTzdXSKPQg4rg5GSPk6Pbq8LakfGJqx8h1+NtU3cJbu5E
	 sCECzegxFo7MFQ9oiQrbY/kojBvbrS9/QuwEpv9v4SOA5iFI0LPngO+wJ7tN6Dmx9u6AB
	 l8tlemhfSJ4vm/gUjFmVK2DzS1ba+Y8q6ziNRjx7JgDTCCIZmCAqnkGOyU8+UVsl08hYd
	 6QbH2PEGQWFquD30xdNGSE5fya4IZzd2ZMVubuFifT1pBwCQCWwaCkhhEqM5qRxQ+kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8sHrU+SGJXId+aSbaNgwTmARjKKbbAN0EKV8YR/aTUU=;
	b=OrKiOQx5uT1HavXH/s4mbE3pL35D/PRmmsQumhbUtzUtsKrcOWBu8jogaNUNG6tKap1A
	 JOU1QvW81jnqzR/4YC6YwXmI6+d/tZAHI3R8+CcidSDEcmwLqnkWN2nvbvbNgVk7Uw/j9
	 HWj9mO5NPem3A4L1l80nnUdLYzFMFn76lg+FpuiOiilBwVqu4I6eeqzV8rl22yOIwQ+Ye
	 zW52EmNHfqv3oaRFkab3Mibi+JCY2Xf4tStMYizHrH73Gggv4sS9rXvnWiDs9iCXi63RL
	 2/Tc2aVP9aA5wOdvREuHyp5BKC2jdBMWbMI21fWd0SjgYAcH3Va8BadNCnPLOALKeTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ueb7d0GH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6065E606A337
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 22:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ueb7d0GH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892970;
	b=ESYJzOX0HMV2MQXbl4mdyHkGds+MhqlRbUtAkGikYFRRia9KufMvwcla9224QGDFeyp2
	 4ZYRrU44qibvGn6NittNdRE8Gt5mdVmJ5GXqFIW/opOrHqxkXa6Ahim4Jw1n52EWSJemW
	 Tmdivn6dTgTy8jWD536B+zMbBVLEqUuDSBBvTr8DMoNFs/X6cwjdaTMowB97NLJ+DDGc2
	 y9011wv3vCQUZJTy1piNqCgf3HwS5QzYfqQ4Xb+h+ZlyErRPXvA0Jr5OroQVZig9OULhO
	 cClOXL9Jcy9weRu4R277/8X+8lrzY0OUg7e63GTSE8C9vwy2wbTgNOGmlLEQCZVJpNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8sHrU+SGJXId+aSbaNgwTmARjKKbbAN0EKV8YR/aTUU=;
	b=bsdWwmxMUSjtSiZ+FcbdwbcBZqQRzjAU/sTe8ZNeljnpVoXjxg2GL20ztXOZHy+hKd2u
	 u/ctuMgaNKIhDbMcJgppYH05OtvFEp7A4yYYUuvcBp/+ERQxq22tISOuY6/718vmgyH4D
	 hFEbgZLFz0dfs6U93aSIzoHT+03WHqsIjZ51KVJRY2GyK+zmbgnl7m1QGc9m3C6oTZ4FL
	 aMKzuAImbCYdHa2FdtUMVzSZMleO44emlgIUmp/xlCO2qfP4ePGV/8+R5mgxC67/bF4Ry
	 jHbOJvR/9xcvPuU1L14MRfBz4BTtWHV1nJ1qtDSk3xe8S6Q1F0NgWyu00lO4y7y9tlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C06501F000DE;
	Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892970;
	bh=8sHrU+SGJXId+aSbaNgwTmARjKKbbAN0EKV8YR/aTUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ueb7d0GHqI/VDXzGqEo8Tc7H619SGSxObMMUNZgvUXDum7Z9yFQ6XP7nm7OZfsZkz
	 AVXsyD6e6JhEnWU/wt57BhIdPsl5uGRxsPt9ZK3sJ5+rXk4a9jEpsXX/NRrTVDrdBp
	 U9Qzgk6BCX8RUF3/axAOOjroPzm0PliqThHJLrSy6INzh9TYsNFmobocTuge5s+ixD
	 gbm3Dfc5eYVyQQcfHYAuP8FUMR+63eRuNWXyc2q7B71R7OTsz14dYDouCF+kiZ2fkF
	 7jr9QQAHRBIpDPzhLw8tjDrJZeS9prrqiMngmdGp6TBiCR2Pf/2R1bYVXdnHKZ4QWD
	 kkuc8HKavbMPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51B81564E7;
	Mon, 21 Dec 2026 22:42:49 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 21 Dec 2026 16:42:50 -0600
Subject: [PATCH v3 2/2] iio: temperature: mlx90635: Reject zero emissivity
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
Message-Id: <20261221-kbug-l2491-v3-2-b059ea89621c@illinois.edu>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
In-Reply-To: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892968; l=1942;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=KZolTonDYIxeTTN5UehSRofmsYIJnlBKKlbQuS4avc8=;
 b=6M954xm5h0DpsaYbQj3NwMckFKPnNRgeAAVu9B59jkg4ScObZ5iYjiUCsAfWwblJtzNSos7gQ
 z0Etc4W4CxgC8sRKl46lXX1EtU8dY79IoD6XJHnsFFOqN8yMzHbcvXw
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90635_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a
value proportional to the emissivity, so the next object temperature
read triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0, and return -ERANGE
for positive out-of-range values.

Fixes: a1d1ba5e1c28 ("iio: temperature: mlx90635 MLX90635 IR Temperature sensor")
Acked-by: Crt Mori <cmo@melexis.com>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/iio/temperature/mlx90635.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/temperature/mlx90635.c b/drivers/iio/temperature/mlx90635.c
index 48c760c980f3..88aa4f6c0279 100644
--- a/drivers/iio/temperature/mlx90635.c
+++ b/drivers/iio/temperature/mlx90635.c
@@ -118,7 +118,7 @@
  *	  measurement to ensure data consistency
  * @regmap: Regmap of the device registers
  * @regmap_ee: Regmap of the device EEPROM which can be cached
- * @emissivity: Object emissivity from 0 to 1000 where 1000 = 1
+ * @emissivity: Object emissivity from 1 to 1000 where 1000 = 1
  * @regulator: Regulator of the device
  * @powerstatus: Current POWER status of the device
  * @interaction_ts: Timestamp of the last temperature read that is used
@@ -765,10 +765,14 @@ static int mlx90635_write_raw(struct iio_dev *indio_dev,
 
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
 	case IIO_CHAN_INFO_SAMP_FREQ:

-- 
2.56.1


