Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151308;
	b=kcCWeI8WpZdlNE9zV5RkFcich6xawnYV/VId/qUHwH3yJHoALZYYdRqrQte6HYrlkMmy
	 2kgZKUyYRtWrhxUoUFnlBxfoZ5P8aZeMnoBUBBWJAk/fgv+AkJkY8t90a7oqoR+2yQWRk
	 WEMmw8maL+W1uclt9ZxQ73pzaFFTwnTBad3bv/iEjAEbQ9NoG1vVCIBp20cicLk5ifqCT
	 9jjoSB+1jSP8OM1LHGt+YHxln1OKPDM1RXU1spV3sC1iK00BJbpD/TYKY2+Na5nb0UKSK
	 cW+qzpCKM7s4aeg6nRHPnvkxIqOoQCD0oHVmXnIDWJsPSXFura2YPfhqsPI3YiaGVlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
	b=o5Lz3Ginv+TUZaCRWJ+uJqjKNV4RHquhmyZzoAtMgsRXAK4I139uV970Z+NVR7/aQFvE
	 h5Inf38RhNMlKMp4UzvTX8VMlWRy8FncPswtN405qx+MDcaDfs2kQoucGhJQuCSFa3S0h
	 4WFHfXrL0YnezwHtoRL2APcuXUE/QtgFQNOKXq9Rv5b+ltwycO7BxizEO481uhznNnoMl
	 kmHcJoab4zZ8djoKOoL8Zg9KSLRUpu+hszOydNGPiEz1fsVRz+PtJbaqsh7LYcAcjqmie
	 2Icb5zX7Ak4DmwLsBGIn4eKzG5y1KBNdwhwPdwWbGu/vQ4WYw1MPcs5xcucyNSpKK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsWmblTE;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9790C606A320
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 18:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9790C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tsWmblTE
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso20556875c88.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 10:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151307; x=1796756107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
        b=tsWmblTETwJCgB0ebs/FvtutIB6Ku/uVtJjKPopoC97t4FytmavfVGBg947rGXHD11
         lkJp9cNBPK+Q5xh0N6DHO2ZzXhy5i8+lU/9FI3WldKCTnfnFyFk+i1HFwpw26CBirl4s
         uX7os/QKBN66NIXeWm9v6xjdopFHtGDba4Bh/bJUa8XLFOIDSU6bFp8B9xMw0DNVBUry
         W+TSMRJ2B1A9DbE8loITr5RjyfskFCRluNlFXzK2+Rteim+PvTn8+W9/yS0mhx10JsVt
         xm0iLl/Stw/yW2kvSFPi05GFnU+NThhD6yRkaPqlq7e2sAL8m3VfGBT/ew4nG5wrpEft
         e3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151307; x=1796756107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCQMLvQM79G6cd2UpUJD18vawTZbPd7R3i3SL2QbPEw=;
        b=xnLTxYbqbHCeQYc15AyUi9tQypROul+d7iEyh+ylMd7ILwwtqA/TgP8uebLh/G2kLx
         8YoY9II4/rbzg2WkVjbwvyrAXeokuk2h8Jw2GHVqcGh5iYhPYGMQIzJ1U7Go85gP+Arr
         t448C0tWRM0bQxdsE3fHlxkotBbNVVYmujEENvoPhskCTODlzvF35Upu3ut0HfGWShlF
         6k+neShoi38eUzrhDet51Vr5t+tn05tSQK8dpMza/XZlTvqp01QXANQ6UCwD3uTyxhSM
         BighefS/TiGppyAmOM1f+rhgPKiz95VzjZqs3jXSLSPDYvmuVaOzZr4UUBUN55GF20on
         4HlA==
X-Forwarded-Encrypted: i=1; AL+hErE9zaetGAj/r+MKtqVdgG6xsJl1FvC8Q8F1pWwCA3TvfLQGrWXpX4rKhEuSmUBznY/8H4hC9c/Dx6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gTL/L0zYIojFEAvfKDqsprCLnxW+wY7YPUuTvpwKDY5tWi/gy
	E1gAJn56w4fWimYHVNAHLTtA5uup9tLyOkXa4VbtLsfCkTG8tNC08n7i
X-Gm-Gg: AZFdTZesiChN2YFdj0hw189+D7xmiYG0LbkO5KWL3xFKiT3SVj7N1fIk3t5YBbbotEx
	dyJdlNGa3XNKYTH2U0JyOOLszuCRuawExwW5Re7h4jm9aVu8Nc1BkhwD8ZdEm2W3OlgZcU+chHr
	MSI27draZe41ZuQ8IYu/Ds9pyONwgDB1hC4P/LpO4R/on5/ta6qhEUNQqEdTbWuBIGBOdxNCYrS
	GjxFLLCRXmrjmnL4vvvph7IyqEPf+zwF0cVDwceFhJJYkbnP6dNN2Y7sDxV8xpbgQCF//6a043l
	ftpVLdZz9CiBtTysCi0jJVSi8aqK0MQcvzPJwwtV3D6iQAaT9xN0dIxwtM+k10gQN47pgGH/G5B
	mZxVteug9S0UgVDe+eEepLvzSwpXES5aOJZrBtsZMHhcG0R1YGQSQhUKHo/KR648QcakV1u+VbV
	b8gfDTWwG1RYKzYLS5v3jgRFm19e6i90PDXBos8h5xozXIS8CpppVP05VvHGmhn9PoD7bD/DOea
	tqXxsAWILUhcLPFu7Xrc0/UBnHJqEyQE9GgZg60xRsls2I7Q7MWLko7hNTJpcCqC37zfhrmNqm2
	IgOuxpGlWfIBWk4Z7/vQVvXwDF06CudK35f9iwyszeH3mWMnLKcuHSxjf7aSBMjCIlpGHsQE4nM
	BymKhc+zBLIbtAVBskfrEAVfmKOSgLZYBkosaJcjS1Q7YA1beOHM1YWXztwmfKwpLBZwSKlg1PF
	mz7xA6ziOSjLZWFSYv6L7OGUkbwk7DGgixEsITnXjSQK2R5H7qFUwAq2CK86w+9Js=
X-Received: by 2002:a05:7022:e80e:b0:1b5:3b6e:e1ed with SMTP id a92af1059eb24-1b55690bcf3mr43213475c88.32.1796151306665;
        Tue, 01 Dec 2026 10:55:06 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm102602775c88.6.2026.12.01.10.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:55:06 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Chuang Zhu <git@chuang.cz>,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ina2xx: Fix capture thread delay math
Date: Wed,  2 Dec 2026 00:24:58 +0530
Message-ID: <20261201185459.410282-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201172037.107305-1-yuti@eastwillow.dev>
References: <20261201172037.107305-1-yuti@eastwillow.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 01:20:36AM +0800, Yu-Ti Kuo wrote:
> In ina2xx_capture_thread(), 1000 * sampling_us can evaluate to a
> negative 32-bit signed int in two cases.

Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
