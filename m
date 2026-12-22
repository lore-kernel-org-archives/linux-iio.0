Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930512;
	b=RwneG/HEgJXzbq1k7RvTcM7FBK/zAIzkltOd5XsuIfVPoRDNE+7G0M9hR3FS4GWWAAaN
	 plbvIQWrqUigpaJpTKJZYuqfPB6a4ds59KhjgwSmhhyw8zwMwllbgOzSwrFMvTovmiseo
	 u//oh0YtlKkNK2mimdJQAxR5J3R0HscGWUyWNNwwmT8EIbzArO8EkrzNZc+vIVoHEzvSt
	 eRrzYSE8ILcZ8yHGZJqX0lTpw2BoQAMabQd97wavOEzmJaDjQ3cFJWnhQ54NGS2PFteXg
	 joAk+hieMSBdCS95VIPBj7rfBCweilX7IlRrLJoXxItL31HIGjBzH7a7QtNLn7z0/Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930512;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:
	 References:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=1eN6SiGIrUQN/Ds1EIV/J/phghBWo6fmFXK7DdmjE2E=;
	b=qGqi0bqyRYr4U866uBWY9L5qoNqklUzYfZRwYAVvSEhLEF1K4zzBQkKneYWCHVRu0nSN
	 PNHsFd8g6yLcTNnV2exh3i7Dtb+d49lfmnV7DSHZc3gB6yt12Rf96W92es9cJxiIxNQLK
	 MGUPrjO26EvJX62wTe0ctMA4GN9pfHiajjE2KOCeYHRSCiMdRn664IiSqIEeCx/cFr82U
	 kJxtn9N4oRKG3cGBHNbz0CPfK8OrHkjxmIeQrirZi3pi6QJFfnqjnz349NcAUJk4j+GKI
	 vfKq51R4sR3etuF2dtBn6GtLMn79gnUmOZBRpupDrwXYMor0hIp/p8B4crJ4pu1L7Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDsCeV+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C33606A334;
	Tue, 22 Dec 2026 09:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDsCeV+O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930512;
	b=rAixXgcVi4FPeXAj/PXOG/8Ay3dvnPjWefw7z824npSPMilwv8b52oYXtVOJ8Yr01ATF
	 7txoTl+Yc+0Oa5YzaOgQ+SrwsN/nHA7AQLkEake8jecN0Ua6vgki32Rq3MIEVFKACww9u
	 L+hrdEfNC5jLZaqHi3gsEhiH9LrHKwPPwmilzsxTlWnZbPruMzgBlMHpnSAJ+lcaNz+Sk
	 BR9hwMd89+Ak3RISQuiD4F2qh1e8RmftSZ6p4EgLmSDfSSAgH1lSNTJaqF7h0p0T/LNCV
	 5YHNAxqxk0R0hqSQlAAvxQ9CAkdnKn9SjqNXGzYAL/sAREgqLWya3yXO7J9Mc81FACA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1eN6SiGIrUQN/Ds1EIV/J/phghBWo6fmFXK7DdmjE2E=;
	b=Tuw7iD4umbkim8tGtKF4QFDDFCvlmnLPc0S3xXRirVWQGHH/sr44yK4TOxgJTAkSmeNN
	 kAq/R+F1T2fn3EMz/8h2mcIVT+cdzjzeQYjGWtzUxk61iAk7B/pi8HAER4CzREqW5TYZ6
	 lbFHppLJAv+HsgD0a53z4sBkhay2FBqqHyL26qMthNbDVQMS64cz57BsW74Dkz+Yssh/8
	 /pHTJtg6ZOm8tlu8V0oiD6Mh/0a7Sh/+VxU5f5wb+eaknS3DKus29z+24uiRYa4aIAxTi
	 wjSfGJSnvWrN7niQb3qhcO0BFbRzv6cnaosvrPsLWP7tkk+sQHj69OuXeRfTul3T95A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DFC91F000E4;
	Tue, 22 Dec 2026 09:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930512;
	bh=1eN6SiGIrUQN/Ds1EIV/J/phghBWo6fmFXK7DdmjE2E=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=TDsCeV+O3Nfe4ylu6x6FNUM32c5WGbtoRlQUuR8fXXvZMfqR70qb5PzlFWJDMYcc1
	 ZJp7BSgjXGgmh7n+hEZEjeGfqpCInp6KnWjqHlCsNVqhuAeZIif5emjk1Tc4pcL0Ej
	 ZQggXpeNqK/2lGpSiIJ1FhDoXTsw/+0vi28Mcsdq05ZDn+ZYxWy6Dezr6vsKgKC1Yf
	 dCEkKg5WIvY8GLHsy66GRzs7Rk1MADRDGbufAowZTyvRy4rPT3low9g92zg6uoyXNs
	 oKpU08O0tpbqBaRdxrTvj8xSaraqvZ2lIiIV6jWSfc5SCfsYgd4DyuPxWCe9mxP18T
	 7S5RyF26qhQEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A598566C5;
	Tue, 22 Dec 2026 09:08:31 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:08:28 +0000
Subject: [PATCH v2] dt-bindings: iio: adc: amlogic,meson-saradc: Add
 Amlogic SC2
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
Message-Id: <20261222-sc2-saradc-v2-1-4ed21f1f5039@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAs+KmsC/22OQQ6CMBBFr0K6dkw7IaCuvIdhMR2mUCNgWiQYw
 t2lsHX5Jv+/P4uKErxEdcsWFWTy0Q/9BnjKFLfUNwK+3lihxsIgGoiMEClQzeCslKIvV8bCqa3
 wDuL8vMse1cHxY5/CYzKkhKUoYAP13KZTctkceplHOAZMmWKtj+MQvvtTk0m6v/uTAQMuz5HEW
 taa7k1H/nXmoVPVuq4/xn4H090AAAA=
X-Change-ID: 20261221-sc2-saradc-fbe7e089c26f
In-Reply-To: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
References: <20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Nick Xie <nick@khadas.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930511; l=2453;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=96IQK8RKa1tD1MH6N8LNvC1X4wiiJT/xf5T549v4GTU=;
 b=I47MznOXIia5ggEWL4q9QK2YWjVFNMxZ6ASIpussWEA3JriZ6LiU95C1MOJSthqmzuz2s/xG7
 +4zE4KLkHxfC15fWe88tzjBEMHJFaQouEKfchtuamn5SYwLHp+MowB/
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 8bit

From: Mayank Raut <msingh2127@gmail.com>

The SAR ADC on the Amlogic SC2 (S905X4) has the same programming model
as on G12A and S4. Document amlogic,sc2-saradc with
amlogic,meson-g12a-saradc as the fallback, as for S4.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The Jio JMSC200A leaves the SAR ADC disabled. ADC conversions were
not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.
---
Changes in v2:
- State that the programming model matches G12A and S4 instead of
  citing the vendor device tree, and drop the Link (Conor).
- Link to v1: https://lore.kernel.org/r/20261221-sc2-saradc-v1-1-f442aebbc00a@gmail.com

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-iio@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
---
 Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
index 535213ba0c5e..863146a98155 100644
--- a/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/amlogic,meson-saradc.yaml
@@ -30,7 +30,9 @@ properties:
           # Usage of this generic fallback is not allowed for new devices
           - const: amlogic,meson-saradc
       - items:
-          - const: amlogic,meson-s4-saradc
+          - enum:
+              - amlogic,meson-s4-saradc
+              - amlogic,sc2-saradc
           - const: amlogic,meson-g12a-saradc
 
   reg:

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-saradc-fbe7e089c26f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


