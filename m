Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073403;
	b=RiOouznuSiquNG5IuLZoVgrz2KUWskqBXPj1APbjLCzxcLxz1hWkZCrtm7u7PpiRBLaG
	 zVGYGOcgBfPszImuUIRfI7nxdUNvzP/Q2qwHm+w6vNCIX0sB2RvCFyvmQPA5g6jDSorXU
	 qW6jDbxEBzHMv3Ik776CbJ+k52+UxI8d03Nm6aJajufazFyJPKtRjiU7IL6wT5AfxiU2N
	 1IBHzStJl0b8fVQUOfwlC1bWUEciapoqgztVSAjj68+4DEx8OsKTQlnQZP0hMT9jxndgm
	 Wpq/QDVWe4HsE5Q/H7ogPBtZoL+tXWRg2M2m1xNuaQgfJai+TwCPhvgWAYMsurweLZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073403;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Cg2rKLG+ZZLadqbesJpJuYyvMWZYHX+Sa0xzkimrw8E=;
	b=iisqBl7UZSLoSk86e9L7JuecwqtgT+xIDoC9OQi2pMmAGadveSPe1kIMF6KbE2H9XBnv
	 hihfdPmwg7bx8RycAG2BUP31jfXy7nTxUGvCGOxXsbLhvpeocGEEYPOAAw/K4vcrRarlR
	 rJQLdcGPppSgAUZ+sgZTsrj9CivwBKu8GzuqsRGJmNsvbYrpSHoTWpZ/8Bu3xwrM9Fnmg
	 IcKxY6KB5iIeiZujvQ3Y06HPUbYzx5KrAg0Jbgf2zjjsuBVfxp7EscpIh5v6ArSCY84xw
	 Y1EIiDjW3GZp/onQQIx18H7eIFNxgL1ZAcrrLNx1DcpKlGUljcVgLGYpwKu1m41EvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwzft22C;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752C9606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 11:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwzft22C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797073403; x=1828609403;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Cg2rKLG+ZZLadqbesJpJuYyvMWZYHX+Sa0xzkimrw8E=;
  b=mwzft22C8sWo9IHmA7lz/BkAA+Qpxf7WlfoXJN10Y8ZS+blTewTwFp2B
   QbgV+4z7KxErQ3rj5b83AEbH2oDBR+c6htqaTHhfAslpZZEG6UfpJOITP
   XwALicP9h9QHkDNG1ralM1y6ZWguZhwnz/wEnUohUVLhZzjzIpLu5bIoG
   nrzUivYyhiPNpp9ZnhJy5iaz5vh6j79ryTPoc8qkjFLaw6CC8AhF8TjzT
   W8dZvqwoKW+bb35AbBkVJdtbsATPKqjlf17y+DlfTXMcb9uew9e/ppFEp
   yiB9JkyvRJoDZjfAwWwbL4MXnl5SMDsNC3ZGaejnx5C4wrjciSuHgoq/+
   Q==;
X-CSE-ConnectionGUID: qCOhtpzqTTm9BAz8An6//Q==
X-CSE-MsgGUID: xUxpArrTRaW3jMhGHG5Tmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5992683"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5992683"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:03:22 -0800
X-CSE-ConnectionGUID: 2fQzMhBIRcGngM8tSGwwAw==
X-CSE-MsgGUID: 396auc5hQ7iuPMTAo9OMGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17807684"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:03:20 -0800
Date: Sat, 12 Dec 2026 13:03:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: maoyixie.tju@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iio: magnetometer: hmc5843: mask the rate code
 and use bitfield macros
Message-ID: <ax0p9bKuBk4hNlVp@ashevche-desk.local>
References: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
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
In-Reply-To: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 04:31:19PM +0800, Maoyi Xie via B4 Relay wrote:
> This is the fix from v1 and the follow-up suggested in its review.

These two LGTM
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


