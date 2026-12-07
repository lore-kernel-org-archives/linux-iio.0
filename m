Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605428;
	b=KULe4D6YkZFqfFCl5Cg3yoL3s0ASzWSXWOJsFnpVmNufNKxCj9G3z16faOF0/Iznz/31
	 k6/8X4MFKlyoH6WY6mMEzYT03vkZJ0oM/PIMyK0qo0H/kFnAahuZR3bfhiTNKPl2Zm5ae
	 lR4/J/d/6F6uuFzeBHCQjTw0SHj/162DA28gnMM7WNMkztQ7HdQJ6Vbo2G0dRbEcldBmP
	 xbQHscPXF9ua0BGusTpWsgsj4XU/dlhNdevL6bsyqRmwq0W+0m97ytwi/l8Gb3Ul3NJrN
	 bEdawuI9cfw3Iv6SpOYY+M3z3ueq4dOcQ5fOfrYrhMeycUlnsUbDMdVemp+a3q16zwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605428;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w6VWm/wDdoLXyfsx+VxpiXpvX7rWzQTJ1tY+i53hz/8=;
	b=4mYjqyZXySTEU3NUIW/YC7Zvlv4Nj0Eo89wkYMOfIGErO8ZafWgNeZiC6enDT9htmpbV
	 maWzSHb8+r7X/l8ZREh8fmm5wf4wQcDzWpwoHxecXi88QCOR/xwTgWSPllgQUTlCVhqKu
	 7qJjCVOSHBNkAtmUvUubW8DLQ6BvyqXHpOcsXfxUgkdBR9m59wenXLATLMPAfy99YUsHk
	 SA5e/NXVTAyS3/t/k8tP8L1XkzTKyBDEhZw/yUHrekorLI6YX032QYt4cGmCXeQCx3vih
	 STMG0kX8eQaRvn3uQYiDbLcBE8wUEJxluzwVvYFOrKeGIX9hu2fK3s+JQNmpIGfmacQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwlzl3Q9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46615606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 01:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwlzl3Q9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796605428;
	b=mQ+fi1oSJFW2QX7nyXcZ5Y0aAel1ripwHodtIMWWlMdbv9F2bIDxbg4Yg/jsNakUTq1s
	 zbaq35IRMO0omuX2vKFy93QztU/VTo2AY3Zcjx6b6NMA7qBa7g6fUgkJg/VM8IvwOtIH/
	 mDSaGGhjytyMAUXrqFwXE0bugRRVpSfinjzSkb78+UhJoCDv84rry51no9v8QIVMJbW6F
	 CYRQOZcmKZGgsk1EdsNKhyHNB/qRdKjPIENsZosfkJduqZ//AiEnFCmJCehJ4xSfywP3H
	 dtXr1blKS7Lha30231zzzIKisVg/AYXsmCIzocyLQHg/6lw8rnby8cypgWbKBW0jK0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796605428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w6VWm/wDdoLXyfsx+VxpiXpvX7rWzQTJ1tY+i53hz/8=;
	b=UieEAocSaBQdKt0rJBWh1It0mtYeUgHiunIv2nO+XjepOaia9+VK1ZH53Me1vTs+x6U3
	 0+CB3fK/r3WwTqGLTFVhn+o+isH+YDX7qItAcFt5u7YiGvl/uUK4RR4MxnsKoCzc8wloE
	 2wY/LclGE/qfBYL82CA6aggEbQPQ9MZtP+fpuskt+QhyhGU34UnOdCu2jL1IrcUv8L/pg
	 cZ9jN4eSGOEjZjkz2nNYfyDwYzJsBITkHb6CoC6Eo0jmO+MNh54bXNEsRjv11+npLKMvZ
	 OuOB35Gyz3JIEfNFxg5I0hSRfW68Ai7gr6f1XKILuVOdypFzQinCL99+ebd3mQWJD0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A80211F0093B;
	Mon,  7 Dec 2026 01:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605428;
	bh=w6VWm/wDdoLXyfsx+VxpiXpvX7rWzQTJ1tY+i53hz/8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bwlzl3Q99W91HNxJuit2WscHdED/YGAe2evamcJcoAYEb6yP8venlEuMUwuPg2GdA
	 0ANsow28uds3pcM6AqmHaXCm0w7/FeAEUp7qW1CSe6DTUzZVYnfnhSOIiwXOIZcm5A
	 zoTStBDIoOAlW3wBY0fpigvb1n2tcV7R0knmIvznbUCmgO0wFCwEhr4kB56jkfkhUv
	 BJnzp2OxtORmjmgrNpm3R8Te1/oO9sYbJZfo8r3+ZS5puVc5+mmrSEUk2DbXfYxcXK
	 JITgfCCAqbQ5YnCLghqugIYWXto1RLrjC4K2AlDJma8lMgyt2CQa4Zn8jFVbHTj5vW
	 GfBAVmGc9JtgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35F3C50A02;
	Mon,  7 Dec 2026 01:03:47 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 19:03:47 -0600
Subject: [PATCH] iio: pressure: hp206c: Fix NULL dereference in probe for
 ACPI devices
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
Message-Id: <20261206-kbug-l2432-v1-1-03fb470bb687@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAPIFFmsC/yXMTQ5AMBBA4avIrDWp8ReuIhYtUwZBWkQi7q5Yf
 ov3LnBkmRyUwQWWDna8zB5RGEDTq7kjwa03oMQsQpmJUe+dmDCJUeSFio0upElSBT5YLRk+v1l
 V/3a7HqjZ3gPc9wMG4Un5bgAAAA==
X-Change-ID: 20261206-kbug-l2432-79a3fb90f45a
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Leonard Crestez <cdleonard@gmail.com>, 
 linux-iio@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796605427; l=1826;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=/i/VhTXK/2LRkAwiRJ6sj6ToLXqMimX9Yyp+ylS2DFA=;
 b=mIV7tkaFDVl+oYI9PR1F6mjLSoxJwLxZbIdPvQ11KU0DJKTZr+SOq7/3fha4A3oZfBy9eRK2M
 X8UDO3K4xsWCBaJCldgTvnPwZfjj1OUEkXhfVAfOrA/rOjw81FW5eE5
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

hp206c_probe() takes the IIO device name from the I2C id table entry
returned by i2c_client_get_device_id(). An ACPI-enumerated client is
named after the ACPI device, which matches no table entry, so the
lookup returns NULL and probe oopses. Use the fixed name "hp206c"
instead.

Found by a static analysis tool.

Fixes: fa4c9c93e93f ("hp206c: Initial support for reading sensor values")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/pressure/hp206c.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/iio/pressure/hp206c.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/pressure/hp206c.c b/drivers/iio/pressure/hp206c.c
index ee34c8908b74..401aebba5abb 100644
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

---
base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
change-id: 20261206-kbug-l2432-79a3fb90f45a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


