Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455300;
	b=Uac/Qbf9DfLTYdOVeC1fBDF0vgNuefbZOCR9U8YEb1jRrRJwe5gVkfyI36EZIN5KXuF8
	 EsQWIsr/Gxvr6VB5dII8tfyEmr/uPKsKJtRVFT/XRAiemAWLsQT8KufytESHuItXfq0uh
	 5ExkaMIc3glQXfibxII63JUZoMEfbVIws3u67YYExTumwqj8r1AXY9ZoQnQXZUpJDdc7n
	 A9YDg9gzwMo6BisxjF1hK77vccCyGANmG1fEmWzLw2dm/QIpdOaWr/wcY/+4oeaJNKHOg
	 KPYvABljSWODSUvSbq2ilLvORmXKwn0KzZRnci/6MmqSKY1tSRdnDdDsKJ+9pnFqtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=WKKv3MufkPJCONyiNP5NgajVunwqZP+PApzsJ7ajvAc2snGfeIMZJdFjR8A9q49EVG+E
	 Jug0oWcjuLhkkzBROINdmmHQLuGAxtJKaHD2o58/E1Qx4ZNgBKcxMQ3U1eKCi7UrK9aF/
	 ULGj7wPOg74rLPEtpU4Jm2RuGq61zZHWQAGRjhLd3ts73CX+qNKJpTczfh67huneNyBWB
	 ndLvhRDYd/5O61nfoSF799VvxwjaL/sw39pe4EL4mSO7IhtTEXASTssMXWSr9AoIT8Jnn
	 mkIlbKyUiUSVfjSOqoDcX04MPVtJH/LcfYPlKKHtt1nNdbf8Wc/vNK59IligDkvggmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F26606A332
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 07:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F26606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vhy8kg9i
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so4005479eec.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 23:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455299; x=1797060099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=Vhy8kg9itYELPq0pwbjMTur2dt0xMt7OBRQAIKXFycLbXAEEVibutuQwhp61xdSTMo
         +tXOqWOPjAxoNdNP0IMi63ZA/K+IQwyZn6VU9clqqfdky7CsyKIJW7zcRBbOTo/TacE1
         q/zzcg1BO6KZd9Xxly3HH11C3stdk8dfISnlZphDk9hB6OtwqJ7MJn1z4oQlDx6wJi6g
         LbaVClZcC1AdrjkzxdXbvKL+taZ0DH0CR4cdfpJqaxdFJl0SAeoh2egtjrVT7xdvt/Gp
         V5m4LcekyV+rdtVEW8z8JEYfPTLOR51Bl1wbLBNRXuJN8UGOOyKyC/LFgq/HOcuUQJi4
         q7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455299; x=1797060099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=Kw8J5FyE9OPdpRR3Rr5VREm4R9JdTkfaX630hhIkffNOaDlfdygqsWmSkvhF2v3Zfu
         qY3T5CSpVxHpryAeDxqGNrHRqZwDpvYISLqC4G1lkPZIQcl2O6txSgCZyd5aNkr/jVfb
         cwY49ya9+QlEqbkXPeR2x4zfZMMGdL1pBgk3xfwfiuNG+psKUlKXI6mQiuSDXhNj56r5
         qIZpgbO0CgWMzxVB6G9VjQj1Rz397QklQ2V9yj3RtSgnp3qGl6Xjl4RDgZkg+QR+3L+i
         tj4I5QNJc9NiR9hjVeWj07obxpwiWQB+/3IxElraY+uDJo3nVciWowS95bbSOdMpjqFr
         z2kw==
X-Forwarded-Encrypted: i=1; AL+hErHZzee0UX0DIM4pkbbEXk5EMVtnRHy7PbIeV0ccEc95E6XFzZqKQPqYgknBx9iAspgstWNEKVPyqlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ST9Qazixbf96Sz59aid5E96W0gq5Z11xC9nYfa1Ym+LMICj8B
	OMl0GoPlzxh5e3YACw8KcaBEjT9CXYlFoVsTsghfzts8N66AHGDiRQ2c
X-Gm-Gg: AZFdTZe0WFcKS8r2WfBsx1uMkx5GFeQ+g8BRhV1LV/WYlkiNc1+mykrGaNqBnTsghcH
	Is8ZYbfL4tpZ32Adr8HyaiK8sZdIDPdo5oF6ZdbDUbgfWhKEzA8dmt0D2FEf+EV7/bm7vz3Kn2K
	68F5VC0iF62Zeh9yPsCJP4xhkQOV2pXmry++mi9h+OmU80PVI8TX3XtWv0j+6B4zrRoxzoVD5jR
	jI2zBhvypbLuWz7wnuUVvHfPL34JvwQ+aipqu3qK96SReLKAReVOmZt5IHDmhomEHUCMNcuWHrZ
	9V7Akt1kDBiaH+dhIRDcCnaRs5AEhJ8TRO8T+L85KI8+wwnjPNDZWScvhsDWUS6E2/OXtnHTKrF
	C2V5SDRXAgDYJnT1a8hinCf73SlugMXvfkDBOjMxCv/rf2lB3pA5W4pLQ0IhKkM/ZoThEIz80R6
	P3jrMv5fJ7XIg2wHfGqmuF0Q4LNkoLoI9ljBUEGLezCQgrorW0KFLGOpmZTs5skqZxgQwyDzK/X
	Ke/aOAe556/xLiY83jOE/qh9id+AAaLMGrjKBnDUZBhW4HmKsRmV1LCSGYj6OIds6aj0q99XNra
	Z3hM0h//jNO4cSXtgC1PeVZF0Q4JK0Tv
X-Received: by 2002:a05:693c:880f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-387521699aemr4239404eec.13.1796455299550;
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:2c39:1352:d693:d1ad])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm16150988eec.28.2026.12.04.23.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:21:39 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sat, 05 Dec 2026 12:51:24 +0530
Subject: [PATCH v3 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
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
Message-Id: <20261205-tle493d-v3-1-19fc44f81339@gmail.com>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
In-Reply-To: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796455288; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=Sa+bpNQvo8P8/eWWw+p8a9FrTqSqn15fR+FqdWArVmI37GY4YNrYjdu+Sk6DckujoDVR2QpZt
 +ilrZ2u4K0xDFaixGTXJxV8OIl7qQQXbPC+vnLDqHu05PMzLB2+Xl3Q
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

