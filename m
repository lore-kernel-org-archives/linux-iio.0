Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637039;
	b=1F2tjfM2xtKyZgJNi5RrE4QH4+ikeupAIoejRHYEKfbiaVyCl3AH5iau26bDuuClA8Hv
	 X5CoiGNJZkSX+AlEj3ZHcfUOr+2AGbuVqXsuQuozt4O4zK69ZqXQrkgBNkKz4r7sO6Ot6
	 RD7fBcfZr/aVs2yflVecLMf9y3MoOlbwIkmeWedWA8p1b6rds0235NiO9kOpSc/FM4h0+
	 4oyB6ueDoO60tmI8qxUgV6Qwg1XqdsEyzK4HriydqoQ3JewH9hie78o00JY5Uo3iyiO1r
	 Nahp/Gm711EEmcUajX18opJ1CQ2YhFvpwgblmof7FycNxINgayJdLcL783kwOhXs/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637039;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=7P08gdZiL6H6XJMUwQMIsRBRdLdons56w0lE7vu0Lf8=;
	b=ZuzbssrhQCv3N7W0F6CrleJIlsVqdtC0SwRdfq+E1xdWoJowEMob2AaLgKlxVRlOinVE
	 hy26U6YDIdMsCWFOM3oHW6cFCRm2EGdVYv8KfJ8TK45R8+QZ9SNNsEM1Wb9lVG03wE1pz
	 DKXhKnP1wfl9SggYSG90FjEGq/b56F2S8b61Y2TxQEhz5hr2WptdvuF/kykWXygl8yzN4
	 jbHcuyrTsHvHUkjEoh4eoLxHkzDRrm6G8Hmci2E8EiDVT78OMcZ3gcIUhPnpGOYVQAqAi
	 6upAriQBZJQM/svzq4q8+ZgYHSzjmgfG+oudVIzwybHbW4ROAVaIqcIISgtAk1cUKXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJyEF65E;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808F2606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJyEF65E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797637039; x=1829173039;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=7P08gdZiL6H6XJMUwQMIsRBRdLdons56w0lE7vu0Lf8=;
  b=QJyEF65EwNcBbxetqV2umX8ibji1mF+rl+Rb394LVMCAEMgqGDxE3j2+
   p0aEA0jX2/cWdnzD4lT9rGZWOZg1M+UD3DNyrGp5P/pFQ+xphg9r1unIY
   y0kocBNt8eQcoPgoxbtal1ocasGaWkOh/K7J/xDtXGSyRiWDFzcsAdV02
   d4i6ZHNCGKdqpVGELs5FVebFo70PQZkIvz+7HSw0CpD2FU313N+ur1dbD
   DyXQpjBTnrm1sw1MiWFxo3Zw5LofqJKpFrGEza08s8XNhYficiGIVLrEY
   8m5LbiLRbgRJnqa3F/eDPcYL3GplBP7gr2qWvY5d6pAIyqn4MrFvyJu90
   w==;
X-CSE-ConnectionGUID: x+SgntRESIi473WclCGJVw==
X-CSE-MsgGUID: QpQsRevXRXeDVB7rwCwXWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6785624"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6785624"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:37:17 -0800
X-CSE-ConnectionGUID: LwDHQfeqRQO/0CwplAazPw==
X-CSE-MsgGUID: asas6C70RYCPPBPHX9pDfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18315613"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:37:16 -0800
Date: Sat, 19 Dec 2026 01:37:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v4 3/6] iio: potentiometer: max5481: Add direct header
 includes
Message-ID: <ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
 <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 08:57:53AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Include headers for macros, error codes, integer types, and OF/SPI ID
> structs used directly in this driver, and drop the unused sysfs header.

...

> +#include <linux/array_size.h>
> +#include <linux/bits.h>
>  #include <linux/cleanup.h>

> +#include <linux/device-id/of.h>
> +#include <linux/device-id/spi.h>

No, these two should come with bus header (spi/spi.h in this case).

> +#include <linux/errno.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/property.h>
>  #include <linux/spi/spi.h>
> +#include <linux/types.h>

-- 
With Best Regards,
Andy Shevchenko


