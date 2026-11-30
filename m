Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058250;
	b=SWQCBJQa5l1L+Y+Ap3/SyqMKI3WU8stUrCUl7ccVsjOf1X6Z12X/U2snM+soBcKHpVdF
	 yesr/YepOIf196ZcVRZXnL1VgeSFkF3mc8wbH6QkXsFBLJtM2Qo6jaH3NmsBpjUJNxlUP
	 rcuVqX7umO/BG0pEdeYYHSOLUXi3wXnoN3rM1eCBUcDv1Rb8p9VbchNsmylTrZaiJQjDW
	 UF2F9EvFV0/7899WpUlhE1AVEF5rWETVwbzwZoOR7IL3aG9zU2MkyOQ6wb9nrhIYHF088
	 fYaY/SbOIRPFuR0yaFw6XD/Sk8///n+4bpaYaCVPplTfP8REOojPjqwqKqAwhRHXetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTZx/O4qstbHB2P4Cg3tR4f9PP67iTGLEQN5zFtgmgU=;
	b=DB7t20OXQ6YW6CumyoNl7n4s6Dv/+Shiuas2CLzwvpqBuvis9FYckZDu+85eU908lJVf
	 nWTA53vcEab2woQPOKgMY/9Qiuj08JjmJgHPi+5pReR3CFESsf0F50t/bVJb1U8PaUEDr
	 YMTktxGWwtF9OjSWr9Lb2KiVHdB6IqGeveOHUoebRXdGJqykOmD+dL6+ptDWpjIZmda5f
	 CwePH6yjbZvUWlee80t1Ckws1RvmzbN5jfKVo/M7U9UI4otsz/7jwRuRKb84QKtuhLCAc
	 zgAsm1xQxkoHCaspgfES/ZZaDbDdD6v5f1ru3tQBmQViL7JAImEKr8RvYyVQFngR4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5khdOjp;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F4D606A32D
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 17:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F4D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E5khdOjp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058250; x=1827594250;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iTZx/O4qstbHB2P4Cg3tR4f9PP67iTGLEQN5zFtgmgU=;
  b=E5khdOjpYWx6mXXr99iA6iE1vSd/eG+zVZmtZ1daflf2O+KgMqfw8gti
   pUpfzm+/RJVddT9s/puI0ta7p3bPekBMJDJOboWimVN9iXZGT6lSoku7a
   HzXQMkyG0/G+zmEsu0Sj6UNUQPlVsRXvgWPBp8RhWXAU7Axq6mA2muVvp
   H8tnHQBL6o2tNbKo2P/c3t7QrapvjJgb7to9GwkTnlsP1R6cH2+XUIUl6
   pW4of3il6FsCvBMINTNnHUI7qWqovEqtBV+ZB6m48ZnYlUAPt/dXkL0o0
   q2MfoaJ4ak75nX3D3HqWirVVT9o2hw87HeHSCnbvCyPwsrsp1Li3stxHZ
   g==;
X-CSE-ConnectionGUID: /RTwXVctSyKibvldjizYWw==
X-CSE-MsgGUID: I3Wkl9apSnCBhKnwu2zyqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4960663"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4960663"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:04:05 -0800
X-CSE-ConnectionGUID: 5aSCn5m3Szum1Fe+NM7ukw==
X-CSE-MsgGUID: OYJBTliWSfq4OCVcju71rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13399787"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 09:04:03 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 219DB9E; Mon, 30 Nov 2026 18:04:02 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 2/3] iio: chemical: ccs811: Use __packed shortcut for compiler attribute
Date: Mon, 30 Nov 2026 18:01:12 +0100
Message-ID: <20261130170400.3629799-3-andriy.shevchenko@linux.intel.com>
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

Use __packed shortcut for __packed__ compiler attribute as it's
a common style in IIO subsystem and Linux kernel in general.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/iio/chemical/ccs811.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/chemical/ccs811.c b/drivers/iio/chemical/ccs811.c
index d126ee12ffe5..d3fe8c512d2a 100644
--- a/drivers/iio/chemical/ccs811.c
+++ b/drivers/iio/chemical/ccs811.c
@@ -70,7 +70,7 @@ struct ccs811_reading {
 	u8 status;
 	u8 error;
 	__be16 raw_data;
-} __attribute__((__packed__));
+} __packed;
 
 struct ccs811_data {
 	struct i2c_client *client;
-- 
2.50.1

