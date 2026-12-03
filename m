Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301847;
	b=yGqwRZV8CXQsxZzBp4PNEnG5MuocS0wcXwJexu+vCClNCgqhERZg2bzEFKj9q/54gKOA
	 IW0+kLyzfMBtVQaTI2SNp7NUXzLx8Ixdxojdp22k7OmvdBi1IddLbZ6AWFFg/PeGijemE
	 1z7zECoQszUBorzZgfXED/yEKbsxpWD+P5BGOacFprotoNugBTfQBrjvz9lS7T1iAJgEc
	 N4KeSDpaB81xmY7ofrkm2E3s/Fq07qVLC5JUCurhrwzTk1YgPIlPxbgCoMY2yk0qe4VeF
	 mHLJWHQYK+uMYG+5fYcw0N3INbC2oFTmy4byE7nLfdZUz4F8W5DWxrB3nsaSzq2R1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301847;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=a81LaPM/SJkpF+8Z56nu7eD0acvjnK3GZVvn9hx0g4c=;
	b=5bUwJjY1DUIF8VIupPyyHvpLDq1p3aZXIcyqwSSE9Ns46FcIbRNKdYvTNsflZH/RZrih
	 NPtyPN0IpMtQOXzGYYnf74oUN3zq49ztMIdCNEnbWh2xCPFsXXKfiZjZhewr157ofUOcJ
	 wpYbeYfDqO6ZJNWE4fn8E+bdvKxwDjbCDXeIE7BkRiBmAVqfKDxScX6Z0fj3ZsKnPsL+5
	 IWizuXTJoq05don3rVsMuCw1Na9b8s5abf3VcfrTBGBb8Kr3j8jbKnj6euRZRLtjwJ/ym
	 IrlBLyHlIS0F94yr5YhjUX0C9vt5XgzGI7QPWk1R29934Res3xgnS7mVNwZVzzHBq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEBLPBc2;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED70606A322;
	Thu,  3 Dec 2026 12:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EEBLPBc2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796301846; x=1827837846;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=a81LaPM/SJkpF+8Z56nu7eD0acvjnK3GZVvn9hx0g4c=;
  b=EEBLPBc2LBbcfdhYUvEbkwubuBp22KOmWwD1kHZ7fPTeDP9Nrj6CzM4R
   KYsqft+Xi+sJAjdlY7maq0EhC7HWVtLPZKvSU+7Hsr8jKybpywgMbKUsC
   OOAylHSvaZV+asXbTrRBxDVJqhkmLi1TDZjUFOrhTxzCiA0VZEUdivuuj
   elBFwenmwg5A3oeS5iU3IhCuHfdrf6QZkKXKEAlZFt8Hu2CuQe0JUdQVb
   JOBZA0Lsh/jHGbRa/J7TAMXfdb+JPeY1lj08kdGu+AOllogVfppTJzwJV
   JK6gwQvztORQ9XiEeIgD+e5u9CRFNBvLwzz4VGS80H6OIQn3574xK+k0n
   w==;
X-CSE-ConnectionGUID: Cb5puVBUSmuOvKnkdTbMrg==
X-CSE-MsgGUID: fCGjJixuTc2gcDFL+EbyIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5263011"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5263011"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:18:38 -0800
X-CSE-ConnectionGUID: cMtZ7bKwTzOJUhT1Y4uAng==
X-CSE-MsgGUID: UWO+7poGTKmYf+E83lIbWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13872978"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:18:34 -0800
Date: Thu, 3 Dec 2026 14:18:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	linux@analog.com
Subject: Re: [PATCH 05/16] iio: frequency: ad9523: factor out the channel
 divider calculation
Message-ID: <axFeGB7_NwktMpeG@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-5-9aee15b7a7a2@analog.com>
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
In-Reply-To: <20261130-iio-ad9523-fw-v1-5-9aee15b7a7a2@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 05:37:03PM +0000, Nuno Sá wrote:
> The channel divider for a given frequency is computed both when
> setting the frequency and, to get the resulting output frequency, when
> selecting the clock source. Add a small helper for it, so that both
> stay in sync.
> 
> No functional change.

Why not making it part of the fix? I mean two patches to be backported, yes,
but it will make the logic much more cleaner from day 1.

-- 
With Best Regards,
Andy Shevchenko


