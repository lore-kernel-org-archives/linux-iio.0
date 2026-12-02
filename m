Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203471;
	b=ZKq6MdtBjh3/FbMZFbruglIlL+yGTdHsml0MIASNB7EEehnpFHkbPetfmQj/t5pHa9dF
	 eAUFWbwDWc3ida2Wx4QCG830Ycj6BoSGCHy1Ud5BFcasF4NEujGb1lUJCYrWbf7EdUUcJ
	 K3cwjDyuaH2YPe/B/w8Ht+pMvwBWoMkI1DWl6FPUADvfD+EvuDv2Qyn+MBp/Rm/u9MseZ
	 I3pMiaBZW8+GHq1fTKIoCmwcbHy3joAJSXxjZNEDV836MCGKI81z89oP1g2tawrJ4uF8M
	 iZ4D+m1L5UJsCbvm8sR6ZTpT7QlSgLTQcnvGWbqe3YkIAKfCFEX7MMECOtBd1bQCMWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203471;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3axu3pb0zxN7FQ1UBt0iKsKszhNWiCFStT40Ohi7SA=;
	b=LP4DE8TxKyDzyw4QPxEjxQ2Ci+RIZTjGL7dA8nFyt2OFh23u2U94jq7GRXsY9x1Z7U5v
	 3c+a6ADLTO8Vy2CMIkJ2FvJaWHC9mHVEYQNdjkpRwSyv2NCddYf5JBCkRNTlIjcaP7SKu
	 G5UYq1HwrILMGmBAl6dbJk76noOSkzYdxfJN8xNVNJVlRq9wkmHrudv5o3viE7EWQBvzo
	 G6lYu8aYi52KAxbWPyBlB9L4C85bd7dYYmmmsYwzfVz9OA0aItpc1WGIwfYnY/4xSt0x+
	 FvQWVx0EFKX0bidBOFsNk9R9/l9jX0LgXwTdfB9052MgYOXXVppU5C4aw9AqncXGZGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWdco3Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BE8606A31A;
	Wed,  2 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWdco3Dp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796203471;
	b=ExPJi9bOVpQ/ZuCtVwMvgGm8oKakDVpTQAA6M9qnaPl2WlaaZ+bQzJTxjoRSsPHe11PX
	 s/zBkANfLK5mwjO6WpimHHvB4FpnpIRNEZ3kzEsWiU5Fk0PTYURodyeNAcG91EfdXPnAa
	 QdmURbcQk3slahKOr9WsfrkwjTeZj6TLfpk2sFWMTtaK0gACni3w7DjyAgcBB/krBTu5q
	 cATqzz8QvEw4qj8kvF+nB9svwiU9XaM00FCzp04bZYaxaFuQX/9oNGJd9zFafUTiQTENh
	 Ucan/RgMSZzhf5aR8IsAMuRAQMDfqWUKb1vqHQA+mwtYPpqSLZVSF2Aotx84JOMj1hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796203471;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3axu3pb0zxN7FQ1UBt0iKsKszhNWiCFStT40Ohi7SA=;
	b=oQpRUrzO9xTkbDt57g1pKyX3V73j4Y4rDnBj2/4H1nj2f7Cw2QOnctVo9NdQKUrm9wOa
	 Xp8Wbt2lwEqN6CPHg4D4h7l0rlmyfcqRsHDF2RQ9a/Lcs5Nr1g9QxbtrVBzwgkwQk6MiE
	 s528u7AEgmNCl2O/2NhnV1qO/pF6mqhCIAa6Qun+BwH1bioKg8gzOUDBvu6mExUQ/mJLx
	 CtLWMLam9IkQeUbwb8uhcto9IbQiomytKJeeRvTftfnjbovmf0teXn/nFQFfOQldZHt2+
	 cR81KENzUffLAPfKvD237n1zvWvn3cIg6zJ/lxjFvYmsNfh+k6ONPNZzH/D3nRF1aRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7F591F00893;
	Wed,  2 Dec 2026 09:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203471;
	bh=d3axu3pb0zxN7FQ1UBt0iKsKszhNWiCFStT40Ohi7SA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bWdco3DpfpYJvReCLg6zd+0b6bVgvJjUZFxR1FXpIC7vAHDz6pqk/ffMKkmnG9RM4
	 K5be44F6odUoKn+GgwHwGwpb4P64gqoNNyvIzmP1csAJTsuLV0QYttJF5qU2gIoBDU
	 /9oaorsxkzKuZaItpsgI1BN8iOrh+QEiNCKDfxLpO6ykW1OZLgbjTkHwqaYlwFfVng
	 TMQ/oDUIAVuwoL7E7Gh80zod9bUXiPHI7QSFPaiwFJw2ltln0TrLqrF53aGXeEX/Eb
	 hBrPnS14S6bUDslaRJem3nMndf1BKtLfMxKvgPTc6mDpbUnbG4/pxkU9cr4e0UObYC
	 JoJB3+sJT7BwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 470FD4F350;
	Wed,  2 Dec 2026 09:24:30 +0000 (UTC)
From: =?utf-8?q?Kry=C5=A1tof_=C4=8Cern=C3=BD_via_B4_Relay?= <devnull+cleverline1mc.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:24:29 +0100
Subject: [PATCH] iio: adc: mcp3422: Add the compatibles from the binding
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
Message-Id: <20261202-mcp3422-compatibles-v1-1-dd8530aabc27@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMzjD2sC/yXMQQqDMBBA0avIrBtIxiilVyldJOPUTqkaMiqCe
 HfTdvkW/++gnIUVbtUOmVdRmcYCd6mAXmHs2UhXDGixdQ6vZqBUe0RD05DCLPHDamxrve9cbGI
 gKGXK/JTtd70//tYlvpnm7wqO4wR40QPTdwAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203469; l=2803;
 i=cleverline1mc@gmail.com; s=20261121; h=from:subject:message-id;
 bh=W3b4FODw0ZfRiIO0Yu/8fIZttQgSrEV6SOw0bHoa+AI=;
 b=iy3NamTncT+qsZ3ix5iLvr7jyE3CkfbEYQewx4WuHSSF+BaPeE+9VY8HJqH4FkEl78YnZ+W/C
 7+rdppnU07+C9damIvgGGzRuPT8AH2+ufgb6fpiPdKur4/8QfeYyDKB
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
---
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

Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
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


