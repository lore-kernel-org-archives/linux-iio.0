Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300443;
	b=G5NgKyoSLhN3h1L6NOHRLZeaNHG8+dLzEUWltTjtsNITetCckRJbYkBQtPtjD4jTWKWU
	 EzgBqjnlWNkkzjFXlYHjKXOx81ySGwuEDdXQyWPvaZhWeKCSJtq3vqFv0anHegXP99Not
	 P/71EiwlDzjIqgLAic7Wb0Xa60TlUwXygHVbCEa6FlzqbKamVK6aQ/JhhsE9KlyauHOAu
	 inEhMh410kon0KlJ9NUIQu3BszUm+cJdPNpHekl3Yk+iCK500KVwnT7V9y3E3xpZhnclH
	 PpH8sTi0goPoY5mYzRZploqRS7O29E/wXblvVNkcTTJWzLG1pon9Lu5bKV8MtW59iIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=LyK3ThWX5BwNMm3/kJ4JM6h/Fw+yo4X/yiUyfsrOVR8=;
	b=O75hvTApZdikZoWkowc+Jge/S99MWA/FShP9jGM2/evlSkrWtAD6iKkf6hsCE5AfvKmt
	 gWfH3v4mWVtyo+wPUMxNeC5iOQ6DhXqbikLIHyfONXxrouKUaz69Ps9HLol1NRJGKjW5Z
	 SOMTyfuHtSzS26nbuXNl9Jk0RdoNQfzE0grAnQn9KIjmPbj8Oj3tD5Aw9HB1W0jnPlwui
	 zjS/e1gUOUBkwqat7YpqJ92Q3AtLVDa/qU2YULXbe50UKVAdwBIuxa4pZz30RqrOnwjSw
	 DagfMP8McYbqvKtVAtoWujPEhzTPu1ONabuw76aRPGtIGnHaJ0+jy5sDW7QNpZ5kfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eM97ffYY;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588A2606A32D;
	Thu,  3 Dec 2026 12:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eM97ffYY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796300443; x=1827836443;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=LyK3ThWX5BwNMm3/kJ4JM6h/Fw+yo4X/yiUyfsrOVR8=;
  b=eM97ffYYAK+hSE7+XQgfzsaCabGN1T04NY76APmElY9fCx8lB/NKenlv
   kgL54E/ZdzYEd1vkooZcCrJmms8YeWY6VsWpLBFyvFEennycLNkNQVVim
   F2aEO9VsE3gmkOMNQ9wAdu8CfHS/VfJtGHKaaYzmjbhBlu05GhHRqSpgD
   04cR5TyNYD2E+T3pPK3PNvArwOne359gaLeBV8k4+ALfRLAnPTBkTqdit
   boJFrwJqo31+ZksRVHgtTi12Hn6mtdQkMOiucJOOLDqF97FjvnNH7Cg6r
   8tm8MRgXvhrDk7LEXSZBEP30paMuAU1wdRstdObicOKbvRvNb9v+mCVM/
   w==;
X-CSE-ConnectionGUID: d36AWzFmTW6G7a1Sw6ib4A==
X-CSE-MsgGUID: YURbW6NtR/6C4uiWw3mJrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5231131"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5231131"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:20:43 -0800
X-CSE-ConnectionGUID: WkqiYC5OSsmqFEfk3F6DTw==
X-CSE-MsgGUID: 6QshYnC/Qn2bsBZDQYry8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14190638"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:20:40 -0800
Date: Thu, 3 Dec 2026 14:20:37 +0200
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
Subject: Re: [PATCH 08/16] iio: frequency: ad9523: rename the platform data
 to config
Message-ID: <axFelXplhFZNOKQx@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-8-9aee15b7a7a2@analog.com>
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
In-Reply-To: <20261130-iio-ad9523-fw-v1-8-9aee15b7a7a2@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 05:37:06PM +0000, Nuno Sá wrote:
> The platform data structure is going to be filled from firmware
> properties, so it is not platform data anymore. Rename struct
> ad9523_platform_data to struct ad9523_config, and pdata to cfg.
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


