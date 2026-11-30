Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058249;
	b=nvBmI4mvAiO+stQ72sk7mhA3HhqLYpPV00TPwc1EyqFQQb1nhjkUlv9cU9eKpju/iN4y
	 0JRxF2UGOabaICpI9l2MNWc3cy2QE81Hjz1iyMQovHXq1Jp/+CorCX0JlQjeiyTnL8W7s
	 ERjF3wI7nEyuICBvvxHqBApGmOP9OhKMKRTZxTKM2WlgP+UdMHCmZG5JhFzgic72Mo/7F
	 /+nMIKhzA/7ml5hvFPNVQhJ7LWS6cIUhW8GgO0t2yPWY6VFqDM2VHuMbd4i2WSKjZrWpy
	 3JmtA6s1LRRh9/NLTJc1bEzPu4yMxqEYp52aFjAdoDIhRQrPFoQ++KkoTnOwLj41Amw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058249;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H8H2gLDFMvLP1Sv82yTC7yGULuwNIIcMfVQM2RQtP1I=;
	b=bMVb89YBy91V3ch08wTrqpv3uxoyveZiShEEbI+jLdNB9UW7u7eLyzJTgzev7aDmjbMa
	 IdnXUSveWDg+Jq6p+YSeRq7s6WVXWP0buPu3EhBBI7P7ig9JGK0kKZsdla0kQF78nfrve
	 WoZaQYmflJ9kDS59T9apQW5bNjWiEO+WOHdZyz5gXqPGe3I2S52V1HZoMaaJqY3o46wUa
	 nBU8eUskPFINvB2MaoN10juGw0kW3H9KCkJxY/M5M3zXVnCZtj9MAfbvo0zX6C2hEHfF5
	 Tl6HsJqMHlAVy+gpESPl2SxMvxALRHcrNfAjbaaCe+69y0aaUdyacORxzWGA8WwjPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QakkM+G7;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44705606A683
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44705606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QakkM+G7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058246; x=1827594246;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H8H2gLDFMvLP1Sv82yTC7yGULuwNIIcMfVQM2RQtP1I=;
  b=QakkM+G7Gu2F0lWjNmq4hkmCD74Ngx07H0My/mhDtvm+CanVTwgIFIoe
   9mKUVK1U/FQZmOefOdheV8nQCdcUUoPi2lnm4zvGEET+j5CdShETz0v6L
   lndaDMeUSLe/NEeUmVYZGxW/96ZJPkFtMNEtJetl4m5lmgXE7byJKJXlN
   +ud+uHDCwC0HE8EMN/0W2j6txM0PC5Hzu8rl2WtfyNZ0ziyiOWvqK8FJh
   EGF8or66PJ6EyhntrhSXL64zkHhoFF0B86ijZ9G9s9dgtYoZb5p0gnWns
   rRdhnH0q+ciEQC9+AbMhTn9f7OucMFVx5ZY/btcdKd/+bzgr//z6obIP/
   A==;
X-CSE-ConnectionGUID: 1GBp3MlcSYKNvyCoBQJ8zw==
X-CSE-MsgGUID: V0vEra1ERuGzv7I73KlnCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4960659"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4960659"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:04:05 -0800
X-CSE-ConnectionGUID: OahnWiqpQXuABTyqB+Z3RA==
X-CSE-MsgGUID: C5GbW+oRTXeR4liB1LAmCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13399789"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 09:04:03 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 1D6A09D; Mon, 30 Nov 2026 18:04:02 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 1/3] iio: common: ssp_sensors: Use __packed instead of __packed__
Date: Mon, 30 Nov 2026 18:01:11 +0100
Message-ID: <20261130170400.3629799-2-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
References: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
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

Sparse can't recognise __packed__ as compiler attribute:

  .../ssp_sensors/ssp_dev.c:30:3: warning: symbol '__packed__' was not declared. Should it be static?

Moreover it appears that the culprit commit (see Fixes tag below)
mistakenly used the non-existed keyword replacing the compiler attribute
with the exported variable named '__packed__'.

Use __packed instead of __packed__ to fix the regression and make
sparse happy.

Fixes: 74c3923344c6 ("iio: ssp_sensors: cleanup codestyle warning")
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/iio/common/ssp_sensors/ssp_dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/common/ssp_sensors/ssp_dev.c b/drivers/iio/common/ssp_sensors/ssp_dev.c
index 40b658d39294..456d59dc53dd 100644
--- a/drivers/iio/common/ssp_sensors/ssp_dev.c
+++ b/drivers/iio/common/ssp_sensors/ssp_dev.c
@@ -27,7 +27,7 @@ struct ssp_instruction {
 	__le32 a;
 	__le32 b;
 	u8 c;
-} __packed__;
+} __packed;
 
 static const u8 ssp_magnitude_table[] = {110, 85, 171, 71, 203, 195, 0, 67,
 	208, 56, 175, 244, 206, 213, 0, 92, 250, 0, 55, 48, 189, 252, 171,
-- 
2.50.1

