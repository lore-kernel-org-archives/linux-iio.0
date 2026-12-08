Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731127;
	b=U0Jj0v3XPkstZC+ZRVoviyDjLo/sJUBbqyR20F7CsJioF516O1xWrzrQO4Jp1EwptGZe
	 cAz+AuvlL3FVQv+ifN0m5e1eSSKBhx+k9+EZyITLCgJ7LhxhHzFq58VPl0aHoVpug9q0Q
	 /hZBzEI4fUthvA+KYYAEiLOSIe6J1esp8+YbDCAxF6XFcWg2+FOyG4OFU42MvyPlnmUCK
	 u2lIfX5wyvgTYx/89rjWvXowyMIyHMQuKmqaJajYNkueBnb1Fe0okF8cM0J6e3JLXm/nf
	 eW5Elox0wrdmxJH6/f1q9P3a+INrYhEU8CW65hdI2CmNyPL23YZY02fAzockI9LtuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731127;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=t+wqjs+/yYywuDh5+V83ey3Z8dBDJG4VGmNJjk2qQMU=;
	b=1WK6LoKjBC5nifzOCOR8bmw+9Rl2aq0TN8W+Pz1NfE6bosK7LlU9UqEHxPF3fkjHyT2s
	 +8jkwCYyjEakoQDoleqIkG5nG/m1SIWnvCz1AMfe6443+eYR5GGk317/9Q+OwiGQzBeXf
	 VI9CF3bshSXZhpqAS7Y2cfiXKYf6d3WucMzixPGGUbK5joLexh7TM6WEM+bZaCK9xDl5w
	 Jjx76L3dN8MIBv5wPe9b/R6DMwOlmy/bKOKgWIoX7igWsK/s/fieFuHj9RDdqM4xFsNG1
	 qQmp2qg5PiBj9moAFml2gQM4OaIe8xZGF7etA1FUKrwZp2gVxbECBYIQwnVCiXCwssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OSJPL+C/";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74317606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 11:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74317606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OSJPL+C/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731127; x=1828267127;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=t+wqjs+/yYywuDh5+V83ey3Z8dBDJG4VGmNJjk2qQMU=;
  b=OSJPL+C/qjUnIgB2fwvV5zvszbPBnPwHq1ZtE1b82bx8FoqKRb2+Z5zp
   MeaoaB0sMnQHCtyYjlLOICrNtiHCG2yCIjs2x6s7i50KX/KgyUizA4BzZ
   +yVuilRn1uYNb26PP3YUrWGbCFvqd8aA0m0Sp30Lf7+zH88ENtCY5koVI
   QTrzen0i+fatxhsAd84AIwwqrC8Epek35sSoiesKHxKeISClHCXmYAJgP
   20uSDMYvE/8TOcCibom08hh0Lyo1i5CNhKXi9zotPnocubvg2bMiPYQFT
   AhxqnNYstif7DzsNm11T1RdcCTbz/DPkLbVRmClsdVYNSOevR8FAfOfaH
   w==;
X-CSE-ConnectionGUID: Z48dTrtdS4mEG3MCGPe30A==
X-CSE-MsgGUID: MmqBWA6MR4y0rmwy2E57UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5572294"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5572294"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:58:46 -0800
X-CSE-ConnectionGUID: di1s3vXrQdSfmd6GzqCPVA==
X-CSE-MsgGUID: hOr1R9fQRTqg7Mxq9ElOfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15209048"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:58:44 -0800
Date: Tue, 8 Dec 2026 13:58:41 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: He Xin <hexin@hexin.host>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH] iio: accel: stk8ba50: support mount matrix
Message-ID: <axfw8aEkSHGck-cH@ashevche-desk.local>
References: <20261208-stk8ba50-mm-v1-1-ef47302f3c0c@hexin.host>
 <axfCttxe1PJyTLWr@ashevche-desk.local>
 <73A15351245A6DD8+281f9ae5-d2bd-4b64-a237-8f54cdfe4edd@hexin.host>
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
In-Reply-To: <73A15351245A6DD8+281f9ae5-d2bd-4b64-a237-8f54cdfe4edd@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 06:22:57PM +0800, He Xin wrote:
> On Tue, Dec 08, 2026 at 10:41:26AM +0200, Andy Shevchenko wrote:
> > These two paragraphs may go to the comment block after '---' line below.
> 
> They are in the message because Jonathan asked for a description of why
> this one is unusual, and that description is only of use if it stays in the
> log. 

Right, but the log of the mailing list is kept archived as well.
Not sure if Jonathan really wanted this to be in the Git history as well.

> I can move the second one below the cut if you and he both prefer
> that, and if a new version is needed anyway I will fold in the `dev`
> variable at the same time so that line fits in 80 columns.

-- 
With Best Regards,
Andy Shevchenko


