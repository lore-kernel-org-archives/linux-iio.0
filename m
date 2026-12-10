Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916885;
	b=dDxVVtTSz2hDXyuzH/c8qH8KtejE3UrwWAx1Y41bZQDEI36Ch+CQP2SRGFGih9ANOsrK
	 n1U8zrtp+dQ3IuOopEbPMeiyRAJT6ROC0d9XaB92JCFF/P3OjlIQEVohfgPt+loGpwc66
	 kni3SPxwePYHn7ZlalGLLV248CFu1L3DhaH1GX42KUrF2RI2OnEP5mgKPVM/kQiveMU2A
	 rwxmBJoM4n2xX2VXsAqt3iJwI8bIfTtrW+c1p/4qe+QD6JzteP3xVo3LM2fyuLLTcMWG1
	 xnPMzQgD1zvIIeueteK02lTJ2Z9b8cGW6+gcKHvvazy0OB5x0RgT34jz+06WxvuSO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=aYCaVkIHnr5Sj0CtpJ0otnlHR7Kl/QsDEEoLEMRk5OY=;
	b=nXA2kxpKUpTz9cUmDoQnWV+Bxaig1QRTkGyuHSg29J8a6YbR0f5+fKA+geDsL0YZMSPQ
	 kTdIRAr5HRJnpp+KXIf+GuVcgjuIo1cM3tDicg0ThAihsKqcgihFGGUF95VMEmibq2FYv
	 BZ1PzV+EwGVeqYC85mmJeoxjDqIJLkBGy1fsF7DQlQxojWjYq3l318DNT+H0Vp0nvZLnq
	 xKVP4RSeEfJ8FFi9ulwN231VQctNKSPS4GimcyyKQRARaS7Yr/zusIWJ5dvshVN8oQBhn
	 0xLlQ/CAUwlOYV0pztFXloQIPZfpKZX3rX/eQuQ4OEbirZ/btPVXRp+9WUpVcgLtq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ayH5dCoY;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D44606A325;
	Thu, 10 Dec 2026 15:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ayH5dCoY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796916885; x=1828452885;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5KQcdb7biJhGUG5p8YVtS1H3tGtYc7J6OKBKgV/f+/c=;
  b=ayH5dCoYBmH964BxnrrYTs1jkKnI1Wc4SSZLvvVQdpdgso9t1YB1EEzR
   tlrWZH1vg8Mec74eygQ0kFqwQOPpwXEP/C4eiLFVnIRI/pdOsTZfNJ3N4
   +g2BTP1M8fVZUouF53zkhtzCorrZE5W+O4fQTEYy5Z4/UNG1Xvc5V2Ln6
   eXTeAVAB6o6Jzc/VPb7zSb5Mc8ZeDbYPHZzOSMtlQz1SAOuE4FB+ShC5+
   OoAhrQTHi/SSFPAiKdZZCUb7cmz9N8OkjTzSEiYyiZdyDnegtX0Yxicot
   tx2r7B8eTlrfgizBJO7+UrKueqrXtQw+VZZ50fh0V+5/qVS4pzzCduD/d
   g==;
X-CSE-ConnectionGUID: +uf0wu4hSz+htBOiOfnUqQ==
X-CSE-MsgGUID: memUQb+qSN6XPABoM3IzDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="379991"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="379991"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:34:44 -0800
X-CSE-ConnectionGUID: HmLboMnHSx+Og4IKHWoUBA==
X-CSE-MsgGUID: hqLoJnWqQ/OqwmfSYjQPJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15629400"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:34:41 -0800
Date: Thu, 10 Dec 2026 17:34:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jaakko Koivisto <jmatko@utu.fi>
Cc: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/6] iio: chemical: sgp40: Add missing header files
Message-ID: <axrGj-KY5gzgPfJJ@ashevche-desk.local>
References: <20261210133756.1122466-1-jmatko@utu.fi>
 <20261210133756.1122466-3-jmatko@utu.fi>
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
In-Reply-To: <20261210133756.1122466-3-jmatko@utu.fi>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:37:52PM +0200, Jaakko Koivisto wrote:
> Include missing header files to conform with include what you use
> (IWYU) principle, and sort includes in alphabetic order. Missing
> headers identified with the help of iwyu-tool.

Terve! Should be two separate patches.

-- 
With Best Regards,
Andy Shevchenko


