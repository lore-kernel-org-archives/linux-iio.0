Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813317;
	b=R8w6gi22SBEPzG3nFl5nyA/tXwKU0kkSLGB6eZJu8iBUltNrTA9CTeutiktn3f0tg9v4
	 QMKH1YVS/dx9xZmUl5Qlk5qAtLoXwnko9kUQ0NEMsTSjlggcT6Sij1wCMRd0WRL2d1Lbn
	 9VxXNxuZaPW0QAvJDiLv12ZWczSDOZEAkLDQbIkxdtxIhmXkYZWEKKP/a2gbysVXfZNkI
	 pX2pWR4urO72hrElamt7TzNnBTo6tzDqQZPqJRya/56eSXTL0ykHHoyx9IpyzBjBKIa6k
	 puqbHGF71NVesZ0UrgY4VNxCauYwRUNsrncePIbu6h8K/CIqyU7SiTQAC1ChTeSp88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813317;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=FN0JRrGc59F1/cC/vvh7kGPrW0m0uOO+Bvet4ydMTaM=;
	b=b6ammL/AKf24O8ewdKFOigDrIn+Tn2JTI7cp9t5N7kNA849qzN62fM+GdtEaofknoB9D
	 XH+PII+wqWA7E9OdQ1ch3GXW/wnCeOGO6sIcWzm+30I8nqYu9N98Rg8YPCIsjhntHKG4b
	 gIMR9Mi70VF1BJHL+oeIOO9/ueZeJdQmcSf0RPYKHAuKFW4OCqgwiBbVSwtpsKZSTHBvL
	 VDajfxkcVApBXP43cNPQ1y/vZGQg18R/5uGL6XyX0ZmnJDvuHXqYqANCnh6K/i8HGLzCA
	 XNDONumgNNJ48Mkq9ARGM7wwe0yYIdiIi7zfjQAr1JfheAoJyP25WmdC9JNd449gw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GAQeMXzz;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD62606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GAQeMXzz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813316; x=1828349316;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=UgaDfT0UWh62j7C9LBqJtvhnVAWk0V8op7Ex9Pa+z4M=;
  b=GAQeMXzznJmdrr2h3JWNqNcYX3OqXb6A10KlniQNGTzD4JnG/6EAXqxd
   u3n3so8nJ8pQKs4UivETOeOlSRtlLtSfOQCNuqxk3uwNamMhVDykVLkSg
   QSlMIVHqXdxqI8/RFZAZyqudZUYNsweve//4KoXY+vf7PqplD9kHJkXXY
   NFQFKfSVHTvsDctgkWIsRKBiG2eLno90jwNmgvCE0GH+Vm+Ha9QUpGAHF
   McT0y+z/idEmk//m476vxfvbRkMLDsbFww7A4f4CFXhJ79nyBNw77CYV1
   hw5xZdpvsLuOe7O5ZVxjB9eCLPR9uv31dU3dnaV8BZJHlPSk1FzcS/fCL
   A==;
X-CSE-ConnectionGUID: stvMkA0SQj+QKSTlH9do5Q==
X-CSE-MsgGUID: XvAGKkVCTXGaYOjV3myCPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="302336"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="302336"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:48:36 -0800
X-CSE-ConnectionGUID: xK8C3uSOQ9WFNQsXoouasA==
X-CSE-MsgGUID: tjvy2q+YQg+OCjsrsheTWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15374745"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:48:34 -0800
Date: Wed, 9 Dec 2026 12:48:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 3/3] iio: potentiometer: max5481: Use
 devm_add_action_or_reset() and drop unused header
Message-ID: <axkx_zUaJzRCv6E9@ashevche-desk.local>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-3-c9a76d882c65@gmail.com>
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
In-Reply-To: <20261209-max5481-cleanups-v1-3-c9a76d882c65@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:45:30AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Use devm_add_action_or_reset() so max5481_wiper_save() is properly
> invoked if registering the cleanup action fails, and drop the unused
> <linux/iio/sysfs.h> include.

This should be two different patches.

And for the headers it should be two patches on its own:
- sorting headers alphabetically and grouping iio (and others if required)
  as Siratul mentioned)

- following IWYU principle (which include the change you proposed here)

-- 
With Best Regards,
Andy Shevchenko


