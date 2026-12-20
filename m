Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806279;
	b=BuGyzg4G+QJkAVNg0llxfZn8N1+d1uBTW73r+SIqhLdelktG0nGOd+Bl89Wt/peE+8wE
	 MA6VW0FBqidWNS3xGy2qPTLF0tsvJX2xsYfbib1Vl2RnlY7b7lFHFX8eDyTUSE/Y/79sD
	 3z8m15UsEixF3UK8EFI6SYQtaia64NqomNCnk+m9Ja/35VX2YubQ6kfLn5VzDrfTqfwZB
	 oMcAzJRxkODn++8fko7VHU3VwROSe28k5xteYXWomm3+qduj967IEtBxTDd6+KcviYrTX
	 OqtJm+tra21y8YABd8IoP96Ka6c+73eqCSWNsUiAX6fLbprs6pIVmY3KoRTGdW2sxhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806279;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uj5q0XkwnhKPyG0aQ8NahJaQJ7SqbJUloGBpSqblU18=;
	b=W3NjY72KoY2Ywf0e4Z9O41ZDPNAErIQHFbLNCIjMtVlhYPbphCGQNXuPSxMbQ8O26f8j
	 5nyyh8lkqBmBMBwLVStQl39qef8OYgOOZX3o38KdnSZmq9FlXhYuuAXedDmqjmy2xpLwO
	 xTS+LPg1z8h+pv5tjvfQSttO8+SmEN/TjSZuVdOocviyJ6jbb4nsvKVBSTvmWrCalmKsU
	 ABdOgmfBX9K3gW877jzFiy2sKceV398U2wQ/JgevVyHGEjDfRAcQTSF31LCfVjMiAgil3
	 ujX0yLbpsL5pl8Guam9WABREPec6JNw1Wq43+HYGPGEKUL13ycJDFYZ1i7CDUBz2vZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=SoICw1QR;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6888A606A69C;
	Sun, 20 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6888A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=SoICw1QR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Uj5q0XkwnhKPyG0aQ8NahJaQJ7SqbJUloGBpSqblU18=; b=SoICw1QR8fP1zDIIp8ixt60uZX
	7KFlDyOhn+Hv2WCUlZkYhQQGqj8CuQkcnmryamcjoRzCeIY48E1rmlGUJiCTjpBY0gvaHbYg2Ju9M
	Xuydwali0AWde+AR2+MqxN3Zjyi2KA4PQBIuBE56wD5olaORylu+upgsj+A7Eb76VqvM=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXD-000000008ed-2QhP;
	Sun, 20 Dec 2026 22:37:43 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Jagan Teki <jagan@edgeble.ai>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 1/7] dt-bindings: vendor-prefixes: Add Higole
Date: Sun, 20 Dec 2026 22:37:14 +0000
Message-Id: <20261220223720.483103-2-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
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

Add the vendor prefix for Higole, maker of the F8R tablet.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f9..5582c5032 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -734,6 +734,8 @@ patternProperties:
     description: Shenzhen Hechuang Intelligent Co.
   "^hideep,.*":
     description: HiDeep Inc.
+  "^higole,.*":
+    description: Higole
   "^himax,.*":
     description: Himax Technologies, Inc.
   "^hinlink,.*":
-- 
2.25.1

