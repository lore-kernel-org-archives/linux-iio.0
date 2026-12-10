Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913268;
	b=bbK2XNRsh1lGk7TdhZtwbVdybejbZhxKx3RdptdOJdYMbc16i9sj7OxUPe+itq4J5bgy
	 EHe2y9rC4AtgEwHoH5RqI2AdzrezscMOhk7IZMHykX1ZfA6DuysK3EddqMNWAMa2LJOm3
	 PiBOl8nmIaa1YWlzpBVCfG/h0dVVBBH75sHNPfZOPdfBJlMmuKo/auEdobfJHSbCESHv5
	 MCHv3M8RgK1BkUN/whBQC9SWcuEP/LYqiNxBaIa4fJWIv9m8OS1ZhNWWljUfYVkFCsopH
	 jFkIJJPYnl5KtQ2ilRB14Kvxa4X5ebFfxwSxgMQ7+qtbRTRYVJC5+2yLAJQwGnL0fUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913268;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=++R6Z+de/Cmft8Ux8ypzN4y7aqriLSUgRCvJW0Y37fg=;
	b=0WjcYQpg7Nxcn4LQBWUqnb17k9FsmPZWtJpkyOve0ZOGJ+uyRc0l0X6pxAACqiJO06gn
	 qehUbqaR5/4nNr0xY2PtXup3PF7Zg9U+5t1XRZvbuFyk/RcPwS1QzhJbgDcj40IGyaZEF
	 WKZr8tebzTvz82E/k7CH/Jbh17Rou+I0En0/zEJMvkbW6pnIoyAU763vd+gXYBUgmf4NA
	 5rj/FcEhb9ife3sQTAiFLikkYGyMJHkppNKZ8+Oshgh1gwDiQofsdoJWXCzadxXrdzYLo
	 ExVZFF8+PBmojbFnltCQl9CqgAy905FEkoUHnHonsFnxGYjlcj+wX294n2L8fUxg4EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eLxQA8xA;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A7D606A31D;
	Thu, 10 Dec 2026 14:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=eLxQA8xA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796913277; x=1828449277;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=LhoUfHEUnkpXAxGAiHiCW1mpGtpTPz+g0wm37qfvwls=;
  b=eLxQA8xAFqXsHto0hqyV+RdKC+Dz3CpOHLAvTvDe/Ux2ZXPUcmnnBXFR
   U2EFWznYJMku7s87VQ1KDdSr3NL4qQIpzHeqBSrmTpchi0IS/KRUA5oq5
   kU+id+8Pl8E8mzX/Fi+Ui8L6/uctOAgkQ2/ERjxSmESBiKJIXpGEEMMCs
   Q8kOLq14LnbbKn6b1rCETu1IlY0rqU2CNPRTqILpN7oFJU3LUspocyxK+
   BwwtIJVhU8BgVphWQ0B26olJXT3kVS7GkBPYmTN+PX17tvkMKypCvHXqC
   IUTbHSgcKTMWNnvPCe1c4BS2mJzj6quneCb9wXHqkivTRi5d61mhUQiBE
   A==;
X-CSE-ConnectionGUID: nCP390IVSO6Qvyh8KdbzLQ==
X-CSE-MsgGUID: eb5GlqaPRyqCYD23X7RpMQ==
X-IronPort-AV: E=Sophos;i="6.29,90,1794898800"; 
   d="scan'208";a="67735192"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:34:36 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 07:34:27 -0700
Received: from [127.0.1.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 07:34:23 -0700
From: Ariana Lazar <ariana.lazar@microchip.com>
Date: Thu, 10 Dec 2026 16:34:05 +0200
Subject: [PATCH v6 1/4] unaligned: introduce be56 unaligned accessors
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
Message-ID: <20261210-pac1711-v6-1-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
In-Reply-To: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
To: Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
	David Lechner <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-hwmon@vger.kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Marius Cristea <marius.cristea@microchip.com>,
	Ariana Lazar <ariana.lazar@microchip.com>, Andy Shevchenko
	<andriy.shevchenko@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913258; l=1617;
 i=ariana.lazar@microchip.com; s=20250825; h=from:subject:message-id;
 bh=CtVQs47TVR2My6cdtGAniQ3YsCbxzxN4iQFJqLUK7p4=;
 b=Xm27MS3XainJX1w/xEPW6HzIauZX8E3w0a9ppOkiRadE5mehs3DLlbr529tVkRqEvELhTSK6+
 pRBnOvAclY1BWfuNYzqM09p0sMMIQhvcy8awYyBb+MKYQyYi9op6i/R
X-Developer-Key: i=ariana.lazar@microchip.com; a=ed25519;
 pk=jmvf1fSxcnzZmXfITM3L94IwutM+wqA1POQHiYyD6Dk=

From: Marius Cristea <marius.cristea@microchip.com>

The MAX34417, IIO driver, is using some unaligned 56-bit registers.
Provide some helper accessors in preparation for the new driver.

Signed-off-by: Marius Cristea <marius.cristea@microchip.com>
[narmstrong: update commit message and move to include/linux/unaligned.h]
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Ariana Lazar <ariana.lazar@microchip.com>
---
 include/linux/unaligned.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/include/linux/unaligned.h b/include/linux/unaligned.h
index 4a9651017e3cb9f407994ef55973908b6917b5af..2105743b1800f1a8c3f498e939e55e4ab0521aa4 100644
--- a/include/linux/unaligned.h
+++ b/include/linux/unaligned.h
@@ -143,4 +143,31 @@ static inline u64 get_unaligned_be48(const void *p)
 	return __get_unaligned_be48(p);
 }
 
+static inline void __put_unaligned_be56(const u64 val, u8 *p)
+{
+	*p++ = (val >> 48) & 0xff;
+	*p++ = (val >> 40) & 0xff;
+	*p++ = (val >> 32) & 0xff;
+	*p++ = (val >> 24) & 0xff;
+	*p++ = (val >> 16) & 0xff;
+	*p++ = (val >> 8) & 0xff;
+	*p++ = val & 0xff;
+}
+
+static inline void put_unaligned_be56(const u64 val, void *p)
+{
+	__put_unaligned_be56(val, p);
+}
+
+static inline u64 __get_unaligned_be56(const u8 *p)
+{
+	return (u64)p[0] << 48 | (u64)p[1] << 40 | (u64)p[2] << 32 |
+		(u64)p[3] << 24 | p[4] << 16 | p[5] << 8 | p[6];
+}
+
+static inline u64 get_unaligned_be56(const void *p)
+{
+	return __get_unaligned_be56(p);
+}
+
 #endif /* __LINUX_UNALIGNED_H */

-- 
2.43.0

