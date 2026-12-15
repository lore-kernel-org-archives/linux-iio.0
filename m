Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321119;
	b=A9N0HGcl3A1wXlOk6Wp2PS8W4sdqKR00q/5s/A3xrFEls1XQ5q+tk97744UUG2rvJ4ON
	 9rtPIi/z3w+iG73AqSPZuWkb+nFxIjMF+9T9L8Mc1OR2QFOU+vF3rkJQH6N2mSVIsl22B
	 5APBM0HSJhOuaAfwwL/jUAtSPCwSE1tcP1IWPdn+8NiYnpVLjWQWUxRzK6thHwP1IrdtV
	 FesaqbVWQr7v4LaDt71hEMkFQ5oUK1Qxcwx1DQEA6Mz336DgcT1r+PWucc31k7mJZPywE
	 AfiFBpw3S9pM0Rnx96AlPFmooLRJUWDDUjCnGQOz/uqeYJ0PxajGrk0q9DErg8TuL5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
	b=uR84dJRaXUo16rhiObryJlnIu97vlt864xG0KGzVsq/juKLcjLXk4MiH8/8L/Fwkq4XP
	 LasX7EraKyPRHN21cqKC1vFi6co5TOqMl1YwKDUM1Pap/ViMdDlXO7MWv2r7JWEOD7xht
	 na0elKlaSeyFO9hzENjTFFHX9ypzuah9/ReDUGibIam+JN8da8scyj2AtDVcJGVQS70ij
	 J+mO/cBeHKiULD4HEh1nnVLpXU03sBiT/CmIQXO8rQltDhnH50fwuXf2bObXNgoRW2ePo
	 wwId6/8HURgdym/e+IiSZcmD0mtnYaTR7AYhvls+qfJHzc+d9kMMgnFjMMTqXNi4LrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QW3LQW/1";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F47606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW3LQW/1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so331930f8f.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 23:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321118; x=1797925918; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
        b=QW3LQW/1l88l/782pwMdehx6Vka9SZSY2bgjtOCZ4KDi6aexd4mwZ2dlqeQaQKMQyf
         jfJuFo8BVNWenK7KPixKthQjZxlpbvreMkzarDRifJOeja9B9WOq1zx1TkF62HjbMjgu
         48L7pKUqEKMVcuH+Fnmy/D4xkFwsz2w7vQv7/p6dCT8hsMSPdu9e3j5gwmHquI31TIaX
         mo3hnPEgRNwtH0LHSycbniIlsxC4zprHbK53WdEps67rSkmNqerrZsJoCUqtBgF3yEpp
         LEbKtM2KaT9MjbgNUueau0di1Pk6U7X3iQDz3y6b1Hn77Lb53cqOkieOt4vrvxBZwUll
         e8Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321118; x=1797925918;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S/GMwiBMhp/Dc5XbaXYnjcCJiC+Z2QqTga0x/4PzHnU=;
        b=IgQqTI+LAwVjDs4PXMeUYeIqapgc13F1QWfySFiE3OiFQpdij3oVrPvaP8qZD4UP1A
         tS1j/1cXtDL2Y4oHt2hIUrAg8Hp0TWhjAPCjNg/SRK0zjo1kAwq8ucyaFYNH+dNBIPkM
         v6DwxA8dEIoaLKUeGgRv0teh8az2cV8rfMhvOoOMBPHA6V2QUBY8NvIQ8viZzBZfi9xo
         A4ZcTqY/rZAeAFtgbxQy5F3XB/uKE1lmw4ac6qajR9IO7tI+QlxM1bDhr+7/2aeR9ANr
         +cJqWpTv9n6sRdLp9QyGVAJxXaW2V2+AmYKad/mb6HdGPgG/1/256TAeRuRhEsCTG/9A
         kJww==
X-Forwarded-Encrypted: i=1; AL+hErFBjOJSb+SjYU0arrRLheMoW+QKZ6CInKRUPPdp5y7tpG6C4+T2ilACVL1BoodG+ukC1DJJJsfVJmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJFDvmqzTSyfBt/neC9tx2m2EBRK3WnpkCPnEvHjRt/MOGAE4K
	g8j1NoxaHB2yCvVYfxIC1r4txC6bROUeRM50ZTO4jQPjxr0qB2rcHWsS
X-Gm-Gg: AZFdTZfngqBJKmdcC8weN0sQtEDNOVq4Ec3eWGk7vVGCMczeb8ozyJZ59anbvPycYcy
	ZfTarKR8BM7nSqRrcJbCJWl64Bz68NkYJn5tJ1MQNjvuG5InQibG6ezxkGWKsxby2dQapV9LmgA
	5H6hOmdACNiHBun6KtT9SeGKQxGnwR8Vr3Pj8OqUGtnYWSh0ESrS5EAXOoIZjtbNqoRrUPPIZ7u
	UYE/rufXW5gySWs1jraV00Rb/dh4O542QLZ9rREV7KgJX3zVCuLXUxMLsii1Is5+mbRxv8y0Flk
	AzI6BMTj30gyd1AQVoMomH4jE1qy9QG0iH3hH7oDnLTqdlWRkzZC2fqjVZBtDq3q8B5sTgxQxS4
	9xJx4aqJ4KZnEe96AAMUzms9BXFIMHIeaKbnsECDH84eGHVRJqkp1/dNSXYEjlt7Yz7+8sXGyIE
	Rk0kQhW7zP/m7p0awoquXqko3ij5U/PabJIwo6uTmDozhe21LKtwsd9pNfFXi82YxBv6LUMM+Qn
	8rrkLbIHJDVaJpFalP2+WcAe+FpPXyMWJJqDZnaIskQiaXjdy8tUYCh9sTMFtXg8q3jPHBfaumr
	K0AV8eA/Dees5Fv4XqefA6MvUwJ4wSyVAsaAzvhokGBhLH8R1r//LJr1vuWhtgU5OnoUEr2tG9Z
	M3VGe39/LpqLVA8hTTU3jYqIXjW7n4gd2CtL/6MYtN5/IL0jbfwMDTxnKJHTGaJ5UVbb+o5XOGJ
	1o957QfIUq1PBsEvAmRhMKgRwzVeRYAkU+uJQ=
X-Received: by 2002:a05:6000:2002:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4e557100a8bmr14768384f8f.3.1797321117652;
        Mon, 14 Dec 2026 23:51:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm1896334f8f.10.2026.12.14.23.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:51:56 -0800 (PST)
Date: Tue, 15 Dec 2026 10:51:51 +0300
From: Dan Carpenter <error27@gmail.com>
To: thedirtypanda001@gmail.com
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: iio: adt7316: rename CamelCase show and store
 functions
Message-ID: <ayDxlz-ZGSVHN0lu@stanley.mountain>
References: <20261215-kernel-fix-camel-case-show-iio-adt7316-v1-1-3bb2b4096f7c@gmail.com>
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
In-Reply-To: <20261215-kernel-fix-camel-case-show-iio-adt7316-v1-1-3bb2b4096f7c@gmail.com>

On Tue, Dec 15, 2026 at 08:42:02AM +0100, Jessica Höck via B4 Relay wrote:
> From: Jessica Höck <thedirtypanda001@gmail.com>
> 
> Rename the internal sysfs show and store callback functions from
> CamelCase to snake_case to comply with the Linux kernel coding style and
> fix checkpatch.pl CamelCase checks. Keep the sysfs attribute names
> unchanged to preserve the existing userspace ABI.

This has been discussed before on the list.  CamelCase when you
capitalize the first letter of a WordLikeThis, but here we are
capitalizing it because of other grammar rules.  It's not related
to CamelCase.

regards,
dan carpenter
