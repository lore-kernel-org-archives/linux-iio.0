Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669765;
	b=XWeJA0J8dpED6n6gm6GtXM93cWcxHTeFwfu54B61Yzg9nQbGAsIgjHR3VRZglWKaxJSy
	 zmMZpiEf24OfrQcSYxb1d+y130fFkqTKzhTnZyVEe7BdYwzNML5Lq9cbGAlqLSm+NnTt+
	 Sf4NM+3Be+rPQkanHmlECXIojBBWnj5n4+iOrRd1nW3bc2kpPVxccsZhsF5B2hmeUeGLN
	 uC4nVy7RBu3sGEYtwkzP2QxU9Fm8lU+pbzPeDwMUDblpp/8lsS4786ndAsGyvzVM6wMhz
	 HkN/PgKkKnpFX52GhE4i0fzG5pn7bGNeZILHZHmLfLrawByrwV70K0FPHG2e5ilnw8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669765;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MXBPgnnOkZlmR/UwZ6vWBn0Obgsev5OrbuJ0UIvgtoI=;
	b=zEL34Jlyl21rbjPXC97kbNwQ8HAi8/nPgLP6mb7O4csxAYgf2v4+yiXajqODcqch8m9Y
	 YuRU4Qm2smt4qj/466yi0dF0H1AZT81z8MAa0cX4FckEVQnG2uxSLa/uNvy+dVlSLCSv/
	 W0ngYqHd/zipTI4NUlCpcAZcLpQ3NG7djgDlN1G7ASn4Utl0tuz1ilsTv2JsA1y2Oedvm
	 u7s+lqtNJ7tUcA5Iolmrs2n/atK6H1kpF6ltU8KkE3bLLWx8eWmiUXSxgHSuPjM2nc8zL
	 jB0ZwOn6kzUu/a8YgI/FyZhHlBcn+HnrOhvl3Owb2prtDM2eARiq3a7Nf8c3YiLPWkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC08E606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 18:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC08E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-4abbe52a747so1480157fac.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 10:56:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669763; x=1797274563;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXBPgnnOkZlmR/UwZ6vWBn0Obgsev5OrbuJ0UIvgtoI=;
        b=e+EAOMXs8Boq2ecSa2AFgjGtiMJJexIXzW07h170GI9/Nj190m7gEpqSFf95rTN1Go
         FGcM5ZTcOTwDtDdAkOB+K++XXspX5BOuntlA/XYXoSqIQucGxpZ67MaLutheEwg0s10h
         R+VwwTOyqWB3QbrG2g2F1waWa3gsn/xW4d6JJzLJ2NuTPCo/3wHotdovxN8D24/u45+P
         gonq1lOBD0HSXkikZG/P5UPbOPrDDoC6b6mhBFCnA8JyR/YgloBpD1vLxwtr+JkrIRwt
         kFgBXL8W4wrjvkpKU3+xd+YUKc1Ipy+hIcY5WL74skxoa4WFDQcZjgJt0KEGc1FRgNWV
         nBJg==
X-Forwarded-Encrypted: i=1; AL+hErFJd603XlcL/jQp2YgW/RgatmY0sftgEWIhhdxuK+b2PPu9Cft2SPqhSXntMefM2b8iDZECXHivssI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNArItuwluE5oIRUTO4Bx029jwSMGFyDkmgI+wKAMrFIwTCSio
	J0uJDJ/4SHw8P66jAVXNxjN43tzxYWG/38By/gOKItUKrIhWZmwEXUIn
X-Gm-Gg: AZFdTZdhxKa4dJZAT/Q2rlGGhyL4IxMnBdyyYK0Uod7LkHBBk7bAhrxSjg/MlSuZG6L
	31vBktDS2Pmek7bAiUq0etC5i7bY44zYNqfspGHHZeI6whQEritrxG3Zso30bLGQgnW8Evi4+YN
	5h1U8AlqHq7SHQaZouc0lplA1Ei5mVMeTK0bXOsAIgm3atxUr1K9tzTbDHzHvaEQ0aPnAxJOrw5
	XklL+yvOw9pp5I3uCuCTuIhH35BTzaFRC7ZOj3P45Af1kdzzgSb/odR4Mhs/ABPvsScme4r/eDv
	QJ48dDIf7kzHososVGvdhzbMDJsduFQBh06ck4FEygmnktrQRATmPTMBU3i+tNhD5O+Tekr9qtT
	BDZHpm+vpglb26YslAG5ybDf0U/FK/UzJolMpXW1vktROJbId9+sm4ERo1R71MHJMPtEkq/Ud5S
	kQ+5bReUNNmHY10Uns3Xvenkn76oLkmuSQQhYLO/p+MdVNlsAQcpxBcLM/9Xga7ahm6cZPNFab+
	1sxtVXOgJzIdUOa6gPL+MdIFGNcs2xaMO9mouX9bResGlHVowIOeHo3HKgZw588dxeLyaGC8ZWp
	4M5BSK0UbKTxwBCixrCJIK6mIQ==
X-Received: by 2002:a05:6871:384b:b0:498:c323:4a90 with SMTP id 586e51a60fabf-4e3d680baefmr9353506fac.33.1796669763626;
        Mon, 07 Dec 2026 10:56:03 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bfdb1747sm8536354fac.7.2026.12.07.10.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:56:03 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: pressure: hp206c: Fix NULL dereference in probe for ACPI devices
Date: Mon,  7 Dec 2026 12:56:00 -0600
Message-ID: <20261207185600.1951301-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axbPGLPyx8jD_Ufa@ashevche-desk.local>
References: <axbPGLPyx8jD_Ufa@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 05:22:00PM +0200, Andy Shevchenko wrote:
> I would suggest to drop fake ACPI ID altogether.

Thanks, Andy. I checked the UEFI PNP and ACPI ID registries as well
and found no HOP entry.

> TL;DR:
> - patch 1: removes fake ID (you may use Suggested-by tag with my name)
> - patch 2: as this one, but with adjusted commit message
>
> No Fixes tag probably is needed as after the first patch there is no
> such an issue.

Agreed. v2 will have one patch that drops the ID, with your
Suggested-by, and this change with a rewritten commit message and no
Fixes tag.

Weidong
