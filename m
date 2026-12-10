Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919298;
	b=qiSdNEvTLZp8BPLLZh9maFGiBg2rwU1Xa+5hYoY2s8tJ9+2RgR8Sxw7EFXYClokaESTO
	 C5PFGrwX+ytp5dkgG2ZSzfj3ND3s5dJ0alM7v2aNsCgiaFqpnCrnUHEnYrDeui7CvS2I9
	 +xr2FAnxrlVjDOmxXUa00+zsinu64Bnk5WdfuXGyeb5EgPbwoyKOt/0vK7iantOth/qIP
	 SiVcVPsk3kU1YGvhU/8rPy0mCDTgki2orAtpinTG8HmgGdmxU1DZX0mz4b1gfCkjxvobx
	 WfujQ5o1W0oyxjj60/ylhlUvbHrsK9sUoUSPCDjkscXeFK2L85EeN5pHgac2103dYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=GkIRuX40MJb1k/Dt/OTBIUGyhP/uo56hJzXGCdrqYd0=;
	b=yluSyuR+fnvXU/txE5ou7MvpbeJvN2ZkWxGB+Sbf5rjKyfvXqxipP8w7EFSWSvQOPYd/
	 +hKd4G5/lN5GKifGevOxzZrTtP9z5MBZAF7bsJ+paqgC6kYT25/WqTFCBMDN0EwjWwDSX
	 +VMegjTgCzIMCvvYiqK/dOCQMAGQ95UF7IPeASbUQDN19Qa1osQ2IpIVN1ZHRJBQVD2hp
	 bAs/ZenImeZcPlcR1+J1qJCvNlH/AdJuHBNViLOPNqByblCfYQszp6KftFGa2wwRU1yMW
	 LySlhCdrcoZ+b1Pv1Cu6cpsUlOi0g8gB2lnp3t6OEnpJdK5DNQIuwyCagQeSWIy6cvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YeMu54v2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDF2606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 16:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YeMu54v2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796919298; x=1828455298;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=GkIRuX40MJb1k/Dt/OTBIUGyhP/uo56hJzXGCdrqYd0=;
  b=YeMu54v2S24aDi4StlbltoK34zQOoQmo1HljNwhV9lIyMXfN9lu9hDk/
   gdW9JwHsEL9Pxfuacl327nhl8VJ9Me6Qx7+k6Mitw0Ha85q1FCd6lq27h
   f+Oaon1xwGFEpYbbBZe8SaaS/b7gwtQfaprVe7Zi7cWOakYm2SdZUoYDl
   5hKdJoTt2VaIJzRCmNhOf7S+A1VD9NG9z7eOcoeZauXD81XwnPkDc36O3
   9G14cRBV59JExhafqgxr169R1wxZIGCIDc2QtA6BWtrbHwqnzgZzyqjbg
   G8J7kUwG+AS/+efX2bD/Vo4gz1niGYKOvNm7kc70h5//+yvYdYorcQTS3
   w==;
X-CSE-ConnectionGUID: wWaH861XSe+1YMR6CvTEuQ==
X-CSE-MsgGUID: 2R8YrJ0ISEio6YYk+02mTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5939569"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5939569"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:14:57 -0800
X-CSE-ConnectionGUID: Na40qDkiSjyOcyn9Jes2IA==
X-CSE-MsgGUID: nDYPH2tSRiqmksczAkQfXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15556682"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:27:16 -0800
Date: Thu, 10 Dec 2026 17:27:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 3/4] iio: potentiometer: max5481: Drop unused
 linux/iio/sysfs.h include
Message-ID: <axrE0UZbZ3UeuQLG@ashevche-desk.local>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
 <20261210-b4-max5481-cleanups-v2-3-a36d00cadf7a@gmail.com>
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
In-Reply-To: <20261210-b4-max5481-cleanups-v2-3-a36d00cadf7a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:37:15AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> The driver does not define any custom IIO sysfs attributes, so
> <linux/iio/sysfs.h> is not needed. Remove it to follow the
> Include What You Use (IWYU) principle.

Nope. It should be much more. We don't want 20 patches for 20 mini-steps of
IWYU. Please, do it once for all.

-- 
With Best Regards,
Andy Shevchenko


