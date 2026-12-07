Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652971;
	b=OcR/15Tim8TAiPsg1O04NmpWSVi/s0UzQxGm31bHC9UNuyx2GGunb2SKV2RfPvNHCW7J
	 xSsd21ua/UmXg1XqKL+ysoiR3foY6/Tu9aTeg5P5F1U2JTi0cO5YjiZgpHa89W+cLLiFT
	 48SMnIiJw9qh1PpgkUTgJA/OTzoAfNQ5eg5vi/KaDodZLJfzqmGGpRRLr0Js5NUgtjth9
	 /kEmeDxTbhiF6if4ghqRtph3Ns8gdOHyPcGyUAO4sFLqRREjdnOVswrWezpVA8EcVow3R
	 j6Q/jFSxvsMYYgLKVNkN4z/m6Ac51HmHBtt2VYzk+n6hZH3jyyYiRDvTjeOoWIgilIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652971;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3WREX8+dPhgMBnRZfBTvKpZI6+kf8uh0WoW6bclwMM=;
	b=P92nb9AMJExEUU2pBoQEj1CI/UEINBhUZ1TzRCKfc0bPQKo9VwhttHy29qxFG4H1ilun
	 qtJj7jRO6xws2PC3fjgHnVkrx1ESNQDWPi7lyG9KqIJ7Dgv6Zz0XVCBrvzoqzd2HC2Ytg
	 k6QPcErEOynhaMf9zJmdtPybJYHd4PyBNsCWBvj5rSiuFRmaQq9p5qw8T7mMaZaCQlgw0
	 lgLlA48cb8MSicWQaYD8S3cPxIPQKK0/5AfqDxYnbJXz4LNbcxyswN1e697obtgANV74m
	 +MnBBJTnoO//PzgphKilYLPpI72XQxMVu9Zvoi7w8jOF6j4eDfJkEzGh+X7Xv8a4PxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwH5y821;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27A6606A31F;
	Mon,  7 Dec 2026 14:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwH5y821
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796652970;
	b=AsbPkATHHmV5vjxOIx0QeEyjHYL1bCJIMoauRkCxngrUeOLbXZQqqIvpRLvW5EcICyVQ
	 v8L+qT2uBknsVD3VY4KnI9xJ1qft6MQSKDgPUfPw7A5v/+Ed1KnKjP9R0iWYZ7pgSuYJa
	 unT26IHrrgGGzFov7qFJrgnjZLjYeiDzgw/FbZ7S4vI0beiRrVQZ/Iap+l7zFLKQ43JxS
	 0uMKHVCYvnmQOcMULXYAPUFAwkQX+oj5t+0vesGiXbC4bO+q5zQq5jh8O/Bv/FgcI5gh+
	 XemYLKa7O9t0GxDJ36pSu+/GNdcsMPSSpBtokeyjJ3wwBC8alLSRujLh9xAjLoYaaWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796652970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m3WREX8+dPhgMBnRZfBTvKpZI6+kf8uh0WoW6bclwMM=;
	b=EhiVuh6c3lX0ANDELpmQhYxW1Q0c5mQlATenyszs3uKS2p5MrY0Q1u+upWJdVva6Xovf
	 GQbIIrg3u/CsSsnrfXtTMwquxIDSnFWNnvZTRSSKjLBROoxu7g894bMX5Lp5gRyI0SWFj
	 8Win74CXuNuaqxDf6l4AIUFMtARqdlgAa4flRZ+ThyN967FLuAHcR45JRLQQPtPqK3BMd
	 +mFAEKi2hV3oHug2xbFhNYcJN+9p+aKrw+X83OXYIUl4j9HDJmuinhrZzK9yEHNGgwLvk
	 bsYzlh7f2EXadiOzrrjeoAEzU2BwQssZO8+TYPOzLz3lgxUdH+nNmJLUW6PQN52a/cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33A4F1F00A10;
	Mon,  7 Dec 2026 14:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652970;
	bh=m3WREX8+dPhgMBnRZfBTvKpZI6+kf8uh0WoW6bclwMM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OwH5y821APVL1YpWwnbwol0qcX0DxOz8FQmVg7KqsLQsnMm9t4byVpGp10u2kvOn1
	 vTkkJN9p40XBOXtw29zjIkCf5jZ8/uN3+3LdKCLcRqUPFNVNeYuxYngVJlGqdkVd1S
	 cfE7xfwmjw68xMMZjCZXHuTdtdPJmMq/sdfP2f77A7RL9eqw27Pyb3YfzcjFsEKqM/
	 V8YaK3UVdZ/7jmqTU2eKFbCPCnMD+eVNGRIAynupwEsMrshNctbjLGLyKBzy6zTcvU
	 xG/remfji56PWezdGnPUsXQr9TS1GOaQYsACCjjtDs8jq4DTO1TVcwPHAAo5XSer24
	 bCkDaQ6FpCmww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9471450D42;
	Mon,  7 Dec 2026 14:16:09 +0000 (UTC)
From: =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD_via_B4_Relay?= <devnull+cleverline1mc.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:16:09 +0100
Subject: [PATCH v2] iio: adc: mcp3422: Add the compatibles from the binding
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
Message-Id: <20261207-mcp3422-compatibles-v2-1-645a65968453@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKi/FmsC/22NywqDMBBFf0Vm3ZRkfFS68j+KizymOsUXiZUW8
 d8bddvNwIEz96wQyDMFuCcreFo48DhEwEsCttVDQ4JdZECJhVJYit5OaYYo7NhPembTURCykFn
 mlMmNthA/J09P/hyrj/rk8DYvsvM+tRsth3n03yO7qN07C/H8LSxKKOFcmadSa2PxVjW95u4aH
 ai3bfsBSORxgsgAAAA=
X-Change-ID: 20261128-mcp3422-compatibles-06044d1b5bac
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Akinobu Mita <akinobu.mita@gmail.com>, Wolfram Sang <wsa@kernel.org>, 
 Javier Martinez Canillas <javierm@redhat.com>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796652969; l=3085;
 i=cleverline1mc@gmail.com; s=20261121; h=from:subject:message-id;
 bh=LIK/tJcCxNycyiurWKJKJM6nXBQ5uUDPORAcyV9iESc=;
 b=na59KPJvGDef2QZIyCnentrxUN+3OK/NTlU9sj9UwkcvbPwpUkQV/p3AUK9NrNfPspfCx9EgQ
 o/fr90yEPzQC3NNvv4jg8RxpI1o687NW83Lh+uazo01cm0KwCzmcT7y
X-Developer-Key: i=cleverline1mc@gmail.com; a=ed25519;
 pk=2UEUVmQyfsiFZkNS7dkgFg0rUmhbcMIytM6NYhxFt/Y=
X-Endpoint-Received: by B4 Relay for cleverline1mc@gmail.com/20261121 with
 auth_id=1594
X-Original-From: =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD?= <cleverline1mc@gmail.com>
Reply-To: cleverline1mc@gmail.com
Content-Transfer-Encoding: 8bit

From: Kryštof Černý <cleverline1mc@gmail.com>

The MCP342x binding, first iio/adc/mcp3422.txt and now
trivial-devices.yaml, documents the compatibles "microchip,mcp3421" to
"microchip,mcp3428", but the OF match table only has the undocumented
"mcp3422". A device described as the binding says still binds, because
the I2C core falls back to the I2C ID table, but its module is not
loaded automatically: since commit af503716ac14 ("i2c: core: report OF
style module alias for devices registered via OF"), the uevent of such
a device carries only the OF modalias, and none of the module aliases
match it.

Add the documented compatibles. Keep "mcp3422" so that device trees
using it keep loading the module.

Tested on a Raspberry Pi 4 B board with an MCP3422 described as
"microchip,mcp3422". Without this patch (on v6.12), the device's uevent
carries MODALIAS=of:Nmcp3422T(null)Cmicrochip,mcp3422, modprobe finds no
module for it and the module is not loaded; loading it by hand probes
the device. With this patch, the module is loaded at boot and the ADC
reads.

Fixes: af503716ac14 ("i2c: core: report OF style module alias for devices registered via OF")
Cc: stable@vger.kernel.org
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
---
Thanks for feedback and sorry I forgot to signoff,
I was testing a new setup.

I added Cc: stable because module autoloading for the documented
compatibles has been broken since v4.17.
Please drop it if you don't think it qualifies.

Regarding the old compatible, I was not sure if it should be kept or
removed, I kept it to keep compatibility with old dtb, as it can be
removed easily any time in future.

An AI assistant (Claude) helped write the commit message, following the
commit-message, find-fixes and stable-tag skills from Sasha Levin's
agents branch (git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git
agents, d8d07dd58c62).
---
Changes in v2:
- Fixed missing sign off.
- Link to v1: https://patch.msgid.link/20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com
---
 drivers/iio/adc/mcp3422.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iio/adc/mcp3422.c b/drivers/iio/adc/mcp3422.c
index 36ba00edf3017..c24119bb41529 100644
--- a/drivers/iio/adc/mcp3422.c
+++ b/drivers/iio/adc/mcp3422.c
@@ -395,6 +395,14 @@ static const struct i2c_device_id mcp3422_id[] = {
 MODULE_DEVICE_TABLE(i2c, mcp3422_id);
 
 static const struct of_device_id mcp3422_of_match[] = {
+	{ .compatible = "microchip,mcp3421" },
+	{ .compatible = "microchip,mcp3422" },
+	{ .compatible = "microchip,mcp3423" },
+	{ .compatible = "microchip,mcp3424" },
+	{ .compatible = "microchip,mcp3425" },
+	{ .compatible = "microchip,mcp3426" },
+	{ .compatible = "microchip,mcp3427" },
+	{ .compatible = "microchip,mcp3428" },
 	{ .compatible = "mcp3422" },
 	{ }
 };

---
base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
change-id: 20261128-mcp3422-compatibles-06044d1b5bac

Best regards,
--  
Kryštof Černý <cleverline1mc@gmail.com>


