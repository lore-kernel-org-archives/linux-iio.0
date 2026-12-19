Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673732;
	b=posqfcfJVAaeCpf0vuJPCYVjcnYNGMI3RORHkrViSbdyhbV40nlft5p0G9erbXmZfUaq
	 38S+yq/GYr+29foVebiaWE6/x0U1xG6jQP9RkyJkHCdDRW5peu6xnyJ/mWRuoCUGEbt6D
	 R4hU6gfQV23LLxhAkEjm6bBedi3Y3t9ruqXTkS3t6dCDtE05/3lgm7dT3DsaRnjBwghcd
	 spIDaCV3lHPCzh295l8aQWowudacylBWoebH5ZWGPpNbJ0DrlREyAk+U3AGqoPICaZpEh
	 /a1/kFSsY3E5qm1EG3p0C+M7eTZ0r/gbeg3dVpEaMa/TczvRWdMDO/Ta0KICc/BLU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=yp1LzjhlgfIibdiDHwamHeZ0hu5GgBezQTeKSDgb6wU=;
	b=atWw05LzC2T675ktiCFQEcVtKBXVAeHKbSBENjz3QNLzh8I5fd4CHrJ+19yf9WuLS4lD
	 09dgk7tr09DJ07N8FFj0F5B2IBZyGiWHH1D9KGegHGk/k4nfak+F6qEc+1ZWL9+6DeKMw
	 Anv4ERvXnKMwT1NNkl/J7PGoyVfPfiQ8irRHxAvCUCgnjVltEH/moK+Jj8xQMmsMT8/gi
	 niyr6iYeQD//Ysf0smk2hBBrOGWq12+SjXUscWTyB5bVhf0ZENRB7j7MSTuaryRlOt7AM
	 QNEFDFqk91SVUvv/pYeKlP2XcFhqJFTU65rEspUpmW3NhtMgVkq7nAUJKhvflK0fHhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nnjjpWaM;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66161606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66161606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nnjjpWaM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797673732; x=1829209732;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=yp1LzjhlgfIibdiDHwamHeZ0hu5GgBezQTeKSDgb6wU=;
  b=nnjjpWaMZlwTULF6lB2gBW3oMDMzwstff0sKD+uLQK3orLaTODVUX+Pk
   q0SwTLK79RW/aSexYRTIN+BrZa5tytVmovifIpfuHzXIMrUcDXSy75Jat
   3oTqUZV/kv/xcI+8aKK86pg880vyXpTYT7kJocNsS7XO/MvfSNEXVQrUA
   OgoscjWbUBTuQZnbZPz9MWjTr48pjuGDM1oXCW15CBXFMdb0xDRLDX4sl
   /cIvaprHXALWOliAV6b2zLHg9Pct1eqd+s0GiMPzclMYpJRgg1KvPCzAC
   X8LtHl6X+W0BYby8CuEI+r2WGo8rQmn0iA+h2Xqgpl3icv/jg2WEzikzo
   g==;
X-CSE-ConnectionGUID: qCfZeiTnQYmAhUrAYwYQ2w==
X-CSE-MsgGUID: s3Eg2YfKRpSvyuWZWQqefw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6718041"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6718041"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 01:48:51 -0800
X-CSE-ConnectionGUID: /IEZjx3jQvunz1f/7XrLrg==
X-CSE-MsgGUID: DOquwYQRT1qAdwWUWgEp+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="19880854"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 01:48:44 -0800
Date: Sat, 19 Dec 2026 11:48:42 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Joshua Crofts <crofts@kernel.org>
Cc: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v4 3/6] iio: potentiometer: max5481: Add direct header
 includes
Message-ID: <ayZS-gkYOUmDTrdw@ashevche-desk.local>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
 <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
 <ayXDqAgMQ6ZkTNr7@ashevche-desk.local>
 <86a374e7-3229-40fd-9bd4-0002e68e5fef@kernel.org>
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
In-Reply-To: <86a374e7-3229-40fd-9bd4-0002e68e5fef@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 09:26:28AM +0100, Joshua Crofts wrote:
> On 19/12/2026 00:37, Andy Shevchenko wrote:
> > On Fri, Dec 18, 2026 at 08:57:53AM +0000, Oscar Alejandro Sánchez Lucero wrote:

...

> >> +#include <linux/array_size.h>
> >> +#include <linux/bits.h>
> >>  #include <linux/cleanup.h>
> > 
> >> +#include <linux/device-id/of.h>
> >> +#include <linux/device-id/spi.h>
> > 
> > No, these two should come with bus header (spi/spi.h in this case).
> Eh, it's a matter of choice really. Uwe recommends both ways.

Hmm... OK, but then it will be really inconsistent all over the kernel.
At least we should agree on what we require in IIO subsystem for all
drivers.

-- 
With Best Regards,
Andy Shevchenko


