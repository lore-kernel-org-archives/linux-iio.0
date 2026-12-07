Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661590;
	b=tjmKRCWKacQ6HS3ZxxDv+0/H/AH/2E3/dfoCDvMxK+px0EMZX/F/z7IJeB2yKHS3Xot/
	 o8ClvUESQvI2i+dfYz2X5+PIcY958uJ/G62kWMUM9R7ntaMx6d2OyaayZRiJXJNmWbG34
	 FG42wsHfWcXgbQz7kkRYvPosFvzDp6wxbQhzS0cYtV1ji7a15h+X2qUfEWsWthHunJgI8
	 Nc4o+5jL0rN1wWBhaMvyND/BZI1xSzILxFdF0LQhW6MTObe8ZTtg+V1bEjpttqrY6/JUL
	 WT6F9UfMmmPW7JnyLJMQ+y9p0Dwanljs5eH5DGl693zbilqEKqlBKgujLnHvMgWJvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661590;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=v8eHrDDf5ovegopzCW/sYPBlOfa0azWm5gN0aBJRlpg=;
	b=w5sM/clxpVF/eUv4FXz+RX0Jids55HWhnGMd5YsETON6e9Iye9bRQRUUcD1xDFdW2Byp
	 RnbAiaoes7h2Me8C8Lv1768ijylalQjXap0wGmKMVm6fLRbBFOfs2E7a9A2VvpbaIB3RL
	 kWe3wy3lfkYSo6pvku28cCBffoadLSZQB1mQfNS12Y2QpxQm9C/y4A6jExudpd2MQ5Di8
	 tM9Wq2TB2yH3rS0EVbccI9WpTmu6eYIkAtLSXVnl14x6GwM85EU/NaD+DLnCCnN3ZE0FP
	 4T7/czEeLWDNQt3X7NVIkQGLQSRJyPP9C1k+ySOmk5p9wkcpsPy7NnNLNyLGybbM0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wsi2+Xs8;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23DB606A31D;
	Mon,  7 Dec 2026 16:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wsi2+Xs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796661590; x=1828197590;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Wr+XsFweL8g9zhhj/BvA00F8hNADxiiyKaic+t/Bx1g=;
  b=Wsi2+Xs8MMYm5GR6NIGSbDVh+eO+kTh3ES2FIr/N1vAkJ2leolsnp7kP
   JD4fCRCmaCWYFXcNdTgt5E156PDIpZtHacDdoume82YLmJB7XJhIsR60G
   AZ3lTTxdL/F38wsZOnr9zoYjzYy4VDv4/G6xW/Qma6Wd02I1ND8E+oEi5
   5moHfrPoZicXf5ew+jjbM7nqjUFzdSUeTT53MEmS23u9ja5xhf6SAai0B
   OIWssnT+P/GJHxu4USbPzWXaxF4FhCzUy5vuoe0N7dCBuULHdfJHhYzpj
   CeX0YVRlwwh7hKhTlXKFMBXeVHbRUlAYtoPwYDWsUGjCm5wWpMcLb2Lml
   w==;
X-CSE-ConnectionGUID: ZAjg7USkRv2PnjQAMK6YGA==
X-CSE-MsgGUID: 9jEHbNmKQsekcKJA0zmPjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="332947"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="332947"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:39:50 -0800
X-CSE-ConnectionGUID: yYjbwijpQDmraq7gPdWgHA==
X-CSE-MsgGUID: oCErvP+2QY+hus+LoIVDWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14629115"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:39:47 -0800
Date: Mon, 7 Dec 2026 18:39:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: aurelie.fontaine@tdk.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] iio: magnetometer: add ICT-1531x driver
Message-ID: <axbhUEXpEiVKZxXW@ashevche-desk.local>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-iio-mag-ict1531x-v1-2-e64942d73e49@tdk.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:17:10PM +0100, Aurelie Fontaine via B4 Relay wrote:
> 
> Add support for the TDK Invensense ICT-15312 and ICT15318 3-axis
> magnetometers, connected over I2C. The driver exposes the raw
> magnetic field readings through the IIO sysfs interface.

...

> + * Copyright (C) 2024 InvenSense, Inc.

Yeah, this driver should have 2027 most likely and hence it's obvious why it
has tons of outdated style that we established for the last couple of years in
IIO.

I even *not* going to review details, just recommend you to summarize the issues
that were pointed out for the last half a year in linux-iio@ mailing list and
act accordingly. Even on a very shallow glance there are many that needs to be
adjusted to the style we use.

-- 
With Best Regards,
Andy Shevchenko


