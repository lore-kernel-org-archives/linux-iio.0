Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316738;
	b=ug2ZT5SKJTQBb9PIaInDKHr78rs4dv38XzLUPcBL+uljgl0nmqoQYcoTLwpK0woa4q6I
	 0SZrthBqy/kC2mSNt1JPKTAuiftLTnvHUt3/DzOX+ebwI0FJEQiyvdG8LW0gsWNupzwM5
	 DHx5ZF0FBhsciuCl8/oblYdhubRYQNlMxetWSWnaOwtHwFYkrR2lAf2i8ZGe+sNZUgcSz
	 /HseRS/6McqeVDs5uTkx4icfGoGzfzBo0MM5DzW89EZED27aarHbjd25LLUnkD66MnPIx
	 DE3sa4xUWYlfyFwouflJ5vDeDTXOzyv8hdDgWvk5F/86b5VIvtM7V8CRqX847th/kBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ORCAPboL+W6Tq6kZxpmygJ8zcotRXPG7HNdKml2rqPU=;
	b=Oa1W724VVO7PVGXyvmS4F2y96oX0dT3m9yMQOB/rOIUUf8i3uqnG2Q6PyBlnyDBg+SR3
	 Fbf3/zXTvPZwxFbOOL7MOXcxUU57UNwHfPw9t7HlqsbOzTRVVke0GpKGwkxfO69v4PFoi
	 R8ZOq75yVb/v8X27j9HiJar9Ca9FQnEJc7Fd6NtotafI6oPRiyuZX1IsdMNMLLwuiYOAt
	 SOJZCmOZU7w+bFftzHLqF2MlGSa4Jz5YecNJgoYTCCnAN3R0sFXsSxYJLTLRSst4e1g5K
	 gX03IRlzJoiFHc0ghs3ESVxxWJpuIUXLcrZPQZ+HEUGW7WQzQxZNa2iVvgt0730qsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KGPff+hC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3762A606A32C
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3762A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KGPff+hC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so55359f8f.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796316736; x=1796921536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORCAPboL+W6Tq6kZxpmygJ8zcotRXPG7HNdKml2rqPU=;
        b=KGPff+hCSsQbUHHcHVsm7qLUQ6MkSEevPFrXsJ1tKAkt5erEb5le+/Btxp7bLCeGOU
         av9iWmjrtekSHevQ5mbuvc1xl9Hw4VriGrj8X3P943dqMyWtz9ajOrTjGwSDyQib6hW1
         13/1EWcWpTDmD1J9MB+mLE7K5yrrnPn+Ue1tRRss9+N7pLXXpoTEkStFRLozy90RYZDE
         3I8Tfvu7D+YElZblJLoFm32nPpnMolYcUcOrfqlFFoPm7Rx5anF6uy0QaVuu1fhZg7IX
         D4N3kc0mq+C6Oa9wQemz/F1TXYT7c67vgVmILsKm3v2oE/GSI9bzmubfzTAS6O6KwNQh
         1Utg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316736; x=1796921536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORCAPboL+W6Tq6kZxpmygJ8zcotRXPG7HNdKml2rqPU=;
        b=nHbHmNk/8U5UKQl+kntWgns/vREKEHJb3cQEF722U2rRA8N7moOoItl9bkpDRIiYVq
         d0JChlGvhD4HdFiGqJx1485XL+cQYdaL8ATGqwFoBaXrfvFkjVWv5Gw1/r9QHc7cD1Fk
         DWSCR9pB/Pcg0LUO5iI30B1WYo/HjVaXlA6Bt1sjs4SA621RUIQMp6dJYBBcSqydQU3U
         KCzUMkq8FnQcLt3q4ol4kIT/hr7QPfAYtjtGhadD/4DJ8xA+i6sWL2GUS26s3iED+ilO
         5ui+o8jJ5tmxi36hUZ9rNRy+Ec3zT//yo7u3QriWw6UlxHWCd3TapTXfudMZCErMOwHM
         Pdpg==
X-Forwarded-Encrypted: i=1; AL+hErEt5JmDdfeamIxwq+dnXfJy2Ec+1Pf9ara5z7r5oDYQWB5k+GtSwPTrIsHEFqtKbsZegS9iinxOFj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mE55ONT7Yf+ZdwpiX7lZUqcrxGcloPHtAVg+WqA+hnJs548xS
	7lFIwDg26XNHFxdf0YKxIHGTdol5GTS8NK8u+3hL2HMt51+/LUNo5u+K0P81vVJy4bA=
X-Gm-Gg: AZFdTZctM/79KwCzJBdyASKU8fYf2GAUQPn/yYT37jH2IkVXLeNJHa/VyWj8ZrcpYfM
	0WksHuP6kyFbe5YiiF5gGAzJJXHJo1DrpXg/09jji/KBAIUeJ3yP2xf46Yqq31RDBZhlMIjrofQ
	5AefXyEKtOA2Qrq5pPh3s5dvfT06e2E1cd5OA2OqhCwbVOpgtEOSYn4cSdB4k8wG5TRrHB9tTEM
	8DNcf1BsWpb36vPPbV2U8PXw/GTBkXmWvBe28neMPjeL1XiNhmHT8D5kWo3EmyuHNPQ1gcOfq7m
	QMEDciV/T8USnD+3Fgn/+LZOSBdCBTuK9QiLG81WWC10iliQm3e1G8WhU/0pP0IolSMT/MJWPn3
	hLgdEVo3z3miw4092VXSVjZwVWfY+7oafNFMZsu61kdMCDNm285Nrh72wg+3Z5AnXW4qKivvyAx
	Qgs+TiVheJV3wTYfDwKonN0yZPjFN/XOMU74/dKHCDvFPPFPvgnrhrA4W+qJevTFjtrdx3KlU+o
	HrizabmNsLIRDpgb1/vVvq4tsBZZoGOK9CCbWCGONhqeK4Jy2Ms+hk2Fw4zjm0LRA9gyN1d657L
	c9HcEqginkIHbUvVHVXYwiMvJKt/wQV3u/3HAgf5VgYUnPZXqoylx1QczZKnZaWmQ0YjABU6IAY
	3zKCkKZDMHb4=
X-Received: by 2002:adf:e006:0:10b0:4a6:8012:19a with SMTP id ffacd0b85a97d-4abb18cb896mr59923913f8f.22.1796316736592;
        Thu, 03 Dec 2026 08:52:16 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm156826f8f.46.2026.12.03.08.52.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:52:16 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: fabrice.gasnier@foss.st.com,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] dt-bindings: iio: adc: st,stm32-adc: add temperature sensor calibration cells
Date: Thu,  3 Dec 2026 17:52:14 +0100
Message-ID: <20261203165214.54424-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The internal temperature sensor of the STM32H7, STM32MP13 and STM32MP15
ADCs is calibrated in the factory at two temperatures, and its
calibration data (TS_CAL1 and TS_CAL2) is stored in a read-only area,
along with the internal voltage reference calibration (VREFINT_CAL).

Only the vrefint calibration can be passed to an ADC today. Allow the
two temperature sensor calibration points to be passed as nvmem cells as
well, so the ADC the temperature sensor is connected to can convert its
readings.

No Linux driver reads these cells yet: on the STM32MP1, the dedicated
digital temperature sensor is used for thermal protection instead, and
the STM32H7 device trees are deprecated. The binding is also used to
describe these SoCs outside Linux, though: PebbleOS describes the
STM32H747 with it and reads the temperature sensor through the ADC
using these cells.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
Changes in v2:
- Drop the stm32h743.dtsi patch, the STM32H7 device trees being deprecated
- Name the SoCs with the calibration rather than the ADC3 connection
- Add background on the users of the cells
- Link to v1: https://lore.kernel.org/r/20261124202220.23721-1-gerard@teslabs.com

 .../devicetree/bindings/iio/adc/st,stm32-adc.yaml      | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32-adc.yaml b/Documentation/devicetree/bindings/iio/adc/st,stm32-adc.yaml
index c4c4575d3fa9..9fe41b89982e 100644
--- a/Documentation/devicetree/bindings/iio/adc/st,stm32-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/st,stm32-adc.yaml
@@ -337,12 +337,22 @@ patternProperties:
         deprecated: true
 
       nvmem-cells:
+        minItems: 1
         items:
           - description: Phandle to the calibration vrefint data provided by otp
+          - description:
+              Temperature sensor calibration data at the first calibration
+              temperature (TS_CAL1)
+          - description:
+              Temperature sensor calibration data at the second calibration
+              temperature (TS_CAL2)
 
       nvmem-cell-names:
+        minItems: 1
         items:
           - const: vrefint
+          - const: ts-cal1
+          - const: ts-cal2
 
     patternProperties:
       "^channel@([0-9]|1[0-9])$":

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.45.2

