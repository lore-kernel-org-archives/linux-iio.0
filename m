Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954447;
	b=0CA/JEiamAE4kIiNXl2rW4huO3NJtKaK2sWK9xS2LSuAvlcnDo6uNU2K68vK7xyZHCVY
	 BtyGR3XNOFZnziFM5hsepJLcOi57Tl28MiTJvNOdkFtSym8nOVqnl/IWFaEModzgXqDAP
	 kjscjvggHCKiKfPPbVFtLKtCXQTrH+fST0CTNd8YmSelwGNRZ6VzqnOHtQFyXCJ5dBxrD
	 iDg3CkhW7THBbppGJHUC4QfmrejmEywl+EkDRCI/QCnX7btyViFTurE26q7FPaVDg+oWD
	 FuHNO/K8ceTIfFGQ+u8BctoPRP5nnDlfb3QX1o0mJ3fJsto3GihNXbVDjbm46Czdfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WF16JVRM5+hAp0n7eNPx6KAvcSNrv9PKaqoYmxG9n8s=;
	b=Y/cSnRBNvHNCvPqVpfieQsghX7NKnbxJSKRZRcDXzvWOZbD0bbmw4Mj9AGXp+KSDi4vi
	 2HeKtTBI9gFkOmCR5a+yy/v0Wm2C/DqdBCYzZ6jhw9QXVeQjGLZsUIo+4yq8aO4wMpXBR
	 4WvuNLjx3+x/CqV0Kf+x91QZJC9SwrVymlR+vIcQv+i+iNCJ45UO5hD2q9+cf9Uu1ahSV
	 dT5EHnjLjCYA7nNLdcCTkFt64i8zC/5XZUlaFlS4NTEM22yW4u70uNp8Ka5VP5hYNt+45
	 okFSsoKdjgKhF9Fz48hdfHLa0YA1aEOh5qZvP0F2lLnOvcPO4Un094NQUmBseFYokkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GLKMQIP5;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1233606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1233606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GLKMQIP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797954447; x=1829490447;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WF16JVRM5+hAp0n7eNPx6KAvcSNrv9PKaqoYmxG9n8s=;
  b=GLKMQIP56DBb6GAJ+VhTpxsFS/0+RTG3GSZi/Wo3IBtPlF5lvKzIEAOW
   is43+QQgMHq5NKUgT0ygUVLU8D2tOp3IlF3OaBtaGzbyBf69fbiszyR7t
   Fb97f9a0N1SgkeeE0FJkprG2rSspOusO+aIAnE4iWCdJTjzH7BZDl9NIb
   uGZ5JmhbfRWsRXr5Xnvs2k8tGbcScWT/F/7mkqgLtb8pOzmtNqle//Xr0
   v6w7e4f70+me9zEIfGsWUOFBqMDZEsxYvi6gNtImDYVaCBNP+U20VxG7a
   y0TXqT9wKH6Is3LYENQrQAbVi5lKWsp+whjKNbBeU6advdyut3xjOeI4n
   g==;
X-CSE-ConnectionGUID: he+Y+ci5QumqYBGv2NMKTQ==
X-CSE-MsgGUID: 7MJkyO5tQGmgXS9HsyVeLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7083209"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7083209"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:47:26 -0800
X-CSE-ConnectionGUID: MbAgt1j1S4aErKsLkyJOlQ==
X-CSE-MsgGUID: pdCguSyeTJaQjW+BYL4tfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19624327"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:47:24 -0800
Date: Tue, 22 Dec 2026 17:47:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 0/2] iio: temperature: mlx9063x: Reject zero emissivity
Message-ID: <ayqbis-ReeuB_NZI@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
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
In-Reply-To: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 04:42:48PM -0600, Weidong Wang via B4 Relay wrote:
> mlx90632 and mlx90635 accept emissivity values below 0.001, which are
> stored as 0, and the next object temperature read then divides by a
> value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
> the same check in mlx90635.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
with a nit-pick per patch.

Also assuming that the val2 is guaranteed to be < 1000000, otherwise we will
have again a problematic case.

-- 
With Best Regards,
Andy Shevchenko


