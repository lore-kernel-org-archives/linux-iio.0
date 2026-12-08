Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718816;
	b=M6xWYnt6kVMdben1P9rrg80PdY7Vey1XSOqi/wS0lSLzdSPCFgGMe9uJ3uk4Ij/s4XWf
	 LPP7KHe1AouspaWy3HaOYGTsZqFLILfWb1zsf105/HR+q+2fHPMrYOeXO609USE5kdKal
	 rvCjrdrwcnPqSlwwxFYk+b46Fi2wdA/+qG0sm5IYA8yZKq4+I52vSdUIS8EUyFJemEuX2
	 XIcCi6aJipngJWED/G02QOCB8eT6PXkKnyKPNQFrw7XNhnAZocCJdmmbnD6wpEEF0QYyl
	 v5mh9nrWi2NEUtQ6bILcqc+TgCQRxE8s1CDISzwjphm8/fad0Bd1NmNbGZS/DIQnd2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=juPmzeozsLVjY/SC/2R8xzExAEKqfwqqXmBwbY5TF6Q=;
	b=blIruVCOE0fe4YFjSeF5Iobqx9cnjPJTcRIB++y07X4noAwav0exmGqf0GlwQs8R1apO
	 XpBGx/zggk6uEIonODGtLEUgVTAxail4NSClcaqYgeVvtTKRGCNZ1BpJ/ytOQZCW26kOI
	 THhMD6OMbYGMZ8bK/qRzDmzNhjwOcdL2FzHGDZ1Ha1k3ec4eofnvLRUJHFKGqsOcRgUyR
	 OS14xXtIw0y9BbiogLclzAeEe65Kjak942KY4nvkGkene6kwgu2fXGR9xwA7DS3usSkdw
	 qMoucl7nia28Ze+XOFdi2aV4fZk36eMjWSg+vxIAFO6rXg2rMB1VvR6+jLdp1y1PvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cOu6JWr7;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A59A606A69E
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 08:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A59A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cOu6JWr7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718808; x=1828254808;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=juPmzeozsLVjY/SC/2R8xzExAEKqfwqqXmBwbY5TF6Q=;
  b=cOu6JWr7OyN14C881aXD08Wrx3ESDRrXahOjvSfYtEyJvBysRZ3SZ38X
   7E55ah+MUyZao/hh1l+JDWczGy04e3H3Sz5D+FIwhD+QikIU6v2M6mM5e
   Ru1uC2uNVDshmZopfZv0ms/LSwts/SHexHKQv4tKWSzUCmIE/RX0c2W8c
   vkNfAOaKUhsNiUzGIyKoZCqcUozmCrD3oqPDwirvimAgBffbI7W1+i2/T
   JCpCsvx41Lhj6YVs0Jidxn+hIYB4Ly5Fiwq40SKB1RwnKJTfspAop+kbS
   Gr2YobJGonyOerbfyAajnQ6y97nvhZtg29Fy0LhD3+drW6hwU03Pn3cfo
   A==;
X-CSE-ConnectionGUID: QWU891G6SS6jk9OkS9LK7w==
X-CSE-MsgGUID: yd36UhPpTYKNSFvsHeB8Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5674089"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5674089"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:33:27 -0800
X-CSE-ConnectionGUID: sD9yE8MJR26vqav+jwFd8A==
X-CSE-MsgGUID: Q7U4qKhYT62PzJFz7C0gfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6379058"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:33:25 -0800
Date: Tue, 8 Dec 2026 10:33:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	William Breathitt Gray <wbg@kernel.org>
Subject: Re: [PATCH] iio: MAINTAINERS: Drop redundant iio list from drivers
Message-ID: <axfA0uZPKyMTlCVw@ashevche-desk.local>
References: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
 <20261208005712.666df8f1@jic23-hlaptop>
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
In-Reply-To: <20261208005712.666df8f1@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 12:57:12AM +0000, Jonathan Cameron wrote:
> On Mon,  7 Dec 2026 03:46:06 +0100
> Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> wrote:
> 
> > Individual driver maintainer entries (not subsystem) do not need to
> > repeat the generic subsystem mailing lists in "L:", because
> > get_maintainers.pl will get them from the subsystem entry. They only
> > need to mention additional lists, e.g. SoC-specific ones, or list the
> > IIO if it includes any file pattern not matched by IIO subsystem entry,
> > like driver-specific Documentation/ABI/ files.
> 
> I think the gap here is
> 
> Documentation/ABI/testings/debugfs-iio*
> 
> The other entries in the main IIO file should get all the other ABI files.
> 
> With that in mind, how about this diff as a tweak?
> Some of these are new this cycle :(

...

>  T:     git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
>  F:     Documentation/ABI/testing/configfs-iio*
>  F:     Documentation/ABI/testing/sysfs-bus-iio*
> +F:     Documentation/ABI/testing/debugfs-iio*

Obviously it should go one line up.

>  F:     Documentation/devicetree/bindings/iio/
>  F:     Documentation/driver-api/iio/
>  F:     Documentation/iio/

-- 
With Best Regards,
Andy Shevchenko


