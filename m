Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624274;
	b=0iwUHmhvCe+FWbR96DbYhCgRDgIQ0MJNo9L62FwnMM1HnZDVYufzWIGLJhgXRVIjWTA6
	 Wqfo3vk1je6J4fmXQE2fCBzT1d2pAukTvrZDCP57XoLcm4aBfLsYMe3uSqvsQ4BrkLGKQ
	 IJIZpJQiOGpR8njGZ+Giu7pl+4XfVZsalB5PRWBTRg9Mjg2DzzpDK7De+XdleTvP49xt4
	 zZrLJS5CneFdD4TBCttMQHMPANgGTEYLEsQyxlCIbhxy1qBDHEaS6Qeu9kWx44eGnF1y7
	 i01tEPgBD5roqio+6OGaRK9fwuiY0e8MJUkkOe3n4GItr1ZRN0CPMl3K6TzFiodOrUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624274;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=YKWZs8SMeI1+GMMBSjryzh+ZLV3F1nCZ1hs+V0CmIv8=;
	b=GIAP96KY2GsXtM+E1Bx+0bx1ff6VBRPRLXVGrLpvsFBlz6/1JqmbLM6WkeYUC8vKARaL
	 XGaEzGEh6rn8uaGwh+FLSNVR08GaqPWyYkd4+COdXlZSu8t+556N95Y1x0WePF9tP21uB
	 Q5SEnsyUGHmJprhXFEMNmsG3IGNeQu/57TOgv8l+5GeG5mzbeQh1gaOeWehPxuUxusfCe
	 8zOo1xD2dx7galAs0u8yvrv4HDTV3aK5J6vvTMsFLsIJNdD8YMHIiXDquXET6wwVylqo/
	 LxfROj6Ru7mHSOH0wzYusqMD191Xqultl6/kB6JI0ekaOWedfMVgFJOTUBMGePnI7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=Aj8PeuMI;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=vLr7v2Vh;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982BE606A688
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982BE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=Aj8PeuMI;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=vLr7v2Vh
DKIM-Signature: a=rsa-sha256; b=Aj8PeuMItVeFkdOy0WP2pe5uK6mKZcNlzpWtJ3v8Otb/wou2Y8zy5vKKe4Lb+Ezb05pEoTVfUuBvtN2JIThZF8lK+sHKNpgK1Dl+apg02WKTuRjNnNRd4QbYy45/DNlUTXzP1FOznTxDVCtnPnQMAoIBPUJwqZA5jWVPdYw01F58qLAVsUWKQ9uAqRS3HPDNSbWbW4POygINUd8/n/P3b9KQmIO0U9TVVpmTNTNfBA+uotTURW9Q4oPlZLEchTqArVYyt6VyjthWkDK9z64+qrzLB8NvcLJhpQRh8KUAW/qvxsZEMzsACm7zswYvtp18PyFC7NoPibXqmmMNUq7pGw==; s=purelymail1; c=relaxed/simple; d=jakkapong.dev; v=1; bh=ooAK3l5SwF06ZDFs7rjXw50QQ0ZSC/Uo9DodWC6S+RE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=vLr7v2VhkkxiA9mRu5f9H7klf2JPY/ka5KEEFiLJWz5oqu3zK2CSoyXWSs8JqYqbnq/UfkuWaz2qmq6d/W5IYUXZFUWHrfpGvVveeloDSICKLw6WFhcWrvmGcbDyeKu60ereWIHt49jTuJ8Np/BuhBCxqKzUSuX4lA7/6Wd37V1hXI/OY2KKqy1sstN+WmDNu8KbuCsLbaPAoC4nbtdCzBJ+IkmocLzs/vXXAEI9LKm9mf6RpUEgqZUcpM8S3Nxb9zjfv4yOCaPVdzg9b644sYrTYMYq1rybeJFYpf/y/SPwUck9gyynD//vKUAugpCE5YaEHvxG+vYNi8gPIS4wZw==; s=purelymail1; c=relaxed/simple; d=purelymail.com; v=1; bh=ooAK3l5SwF06ZDFs7rjXw50QQ0ZSC/Uo9DodWC6S+RE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -2069572735;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 30 Dec 2026 09:50:54 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 1/2] dt-bindings: iio: magnetometer: bosch,bmc150: Add BMM350
Date: Wed, 30 Dec 2026 16:50:34 +0700
Message-ID: <20261230095035.33492-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230095035.33492-1-me@jakkapong.dev>
References: <20261230095035.33492-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Add the Bosch BMM350 three-axis magnetometer to the BMC150 binding. It
uses the same properties: an optional interrupt pin and the VDD and
VDDIO supplies. The chip also supports I3C, so add an I3C example.

Datasheet: https://www.bosch-sensortec.com/media/boschsensortec/downloads/d=
atasheets/bst-bmm350-ds001.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---
 .../iio/magnetometer/bosch,bmc150_magn.yaml   | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmc15=
0_magn.yaml b/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmc1=
50_magn.yaml
index c1a6892b0194c..d236061ab592f 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmc150_magn.=
yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/bosch,bmc150_magn.=
yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/bosch,bmc150_magn.yaml=
#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
=20
-title: Bosch BMC150 magnetometer sensor
+title: Bosch BMC150/BMM350 magnetometer sensor
=20
 maintainers:
   - Jonathan Cameron <jic23@kernel.org>
@@ -15,6 +15,7 @@ description: |
   however, so a separate driver is used to support the magnetometer part.
   Datasheet at:
   http://ae-bst.resource.bosch.com/media/products/dokumente/bmc150/BST-BMC=
150-DS000-04.pdf
+  https://www.bosch-sensortec.com/media/boschsensortec/downloads/datasheet=
s/bst-bmm350-ds001.pdf
=20
 properties:
   compatible:
@@ -27,6 +28,7 @@ properties:
           - bosch,bmc156_magn
           - bosch,bmm150
           - bosch,bmm150_magn
+          - bosch,bmm350
       - items:
           - const: bosch,bmx055-magn
           - const: bosch,bmc150_magn
@@ -61,5 +63,25 @@ examples:
             interrupt-parent =3D <&gpio1>;
             interrupts =3D <0 1>;
         };
+
+        magnetometer@14 {
+            compatible =3D "bosch,bmm350";
+            reg =3D <0x14>;
+            interrupt-parent =3D <&gpio1>;
+            interrupts =3D <0 1>;
+        };
+    };
+
+  - |
+    i3c {
+        #address-cells =3D <3>;
+        #size-cells =3D <0>;
+
+        magnetometer@14,77010330000 {
+            compatible =3D "bosch,bmm350";
+            reg =3D <0x14 0x770 0x10330000>;
+            interrupt-parent =3D <&gpio1>;
+            interrupts =3D <0 1>;
+        };
     };
 ...
--=20
2.47.3

