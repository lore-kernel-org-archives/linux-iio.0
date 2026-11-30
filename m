Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058250;
	b=zNVEpULspAeIsvR76jZ1sQwxVzsGHPZ76sKuoFrlvsUb9iam7RHqPhdkd9BhFSNpJtg0
	 Z9nqXAkH9E5rnC/lKiUdxr22qKkHOC3xcCP4cCghF0IUK+OXazrTRwuzD02E4jJrTDTPe
	 To5KvLBgLqTpO81krPY7f1N8wUnC8DtolR+7VhsCjcTAuZrMJFbH8YH1D+GyL7t03iknw
	 qxJbfCpDYmHFZHHOM4nSDR5ze0uim5kXw4YZQmgdqgn9waP8ifDTfLZcTL4Ct1ihkikGk
	 fw51Yirjd2P5VABJGQODgFY/lBLaJOeLevYvjXebbsyFmomHONY3QJqBHZdv7WbOYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r4c2HkbijH2WeGGkAObGyKfWl32UYO8eAPoujs/m7P4=;
	b=iiqjYNBLs3wBWI3gGm9i12btwAuDEPPp/dPtzQLz7Osok7oUGu/8GzTJezltB2eg+cqW
	 8jzd97IFYPeQHJx/P5NgAt8BsHEwZhYXFBSpzBccPRAmcgGRIjHg5fKjB4oGxvKPkSFL0
	 gkAjQ9av4DLBCJ4p9D97Lza43DpBVcCDzWySLcUqXP0M5tSVNSR/cXT5pHrOMCXvtCiui
	 kvAI4kYZoH9zT9ix6ON1axHauhBAKIazNW7UHyeDp/Y7SfZzSqpxKMu59KMeXdFlirsAH
	 Iq5WuVx7HP1InX6tp8xGyZUFqTi2wykLDfD4cxRcR4L066fXC8JsK3Brd4tysx2429g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9BsH8Me;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB81606A331
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 17:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB81606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A9BsH8Me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058250; x=1827594250;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=r4c2HkbijH2WeGGkAObGyKfWl32UYO8eAPoujs/m7P4=;
  b=A9BsH8MemD152yHztcdruJkRq8UmBj5iAONKP+24QEk02CVArPW8TZcv
   w0FVkljtTFXZUy/yQZjxhdjf3qSV7Txw5z7153YxNvZGwf5XzWjp0hsDi
   YccYJ9DuHp/Yl2EyvzFCkdrYXCxRsLIomHRoF35mSUjnHrK9c9rHLUYh9
   8fT4UogsWxepQ7IofY5WRBpd3K3O58LJaI792xewzWhutmOoqc08SvEAi
   u76Rua5/MX//Kwq7d5ZNTBX/bQ3pBZPHlb74wqeBM0MhuO18IpDS1pVrP
   I7wLhQ7Uf9VGX2WIAPlS+R7OhsK1kc7hTsT6iM5CoUXpZFQOUHPCsiRY1
   g==;
X-CSE-ConnectionGUID: vwraYBnfSjOZJ5peVofpjA==
X-CSE-MsgGUID: X1LKtPxRTBiTcSOw7qGV8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4960655"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4960655"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:04:05 -0800
X-CSE-ConnectionGUID: tlRfIQldTxWdsV8HpTOuYA==
X-CSE-MsgGUID: WdbXIegYRoeKm+tamccleQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13399788"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 30 Nov 2026 09:04:03 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 1A86499; Mon, 30 Nov 2026 18:04:02 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v2 0/3] iio: Unify __packed use and fix a hidden regression
Date: Mon, 30 Nov 2026 18:01:10 +0100
Message-ID: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

While checking the Sparse errors on IIO subsystem
(to make it sparse-error-free) I noticed a one issue
in ssp_sensors driver which appears to be a regression
that is fixed in patch 1. Patches 2 and 3 to unify the
style of __packed use over IIO subsystem.

In v2:
- added patches 2 & 3
- rewrote commit message of patch 1 (Jonathan, Sashiko)

Andy Shevchenko (3):
  iio: common: ssp_sensors: Use __packed instead of __packed__
  iio: chemical: ccs811: Use __packed shortcut for compiler attribute
  iio: chemical: sgp30: Use __packed shortcut for compiler attribute

 drivers/iio/chemical/ccs811.c            | 2 +-
 drivers/iio/chemical/sgp30.c             | 2 +-
 drivers/iio/common/ssp_sensors/ssp_dev.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.50.1

