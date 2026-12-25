Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217346;
	b=3nubv48tNG/lKDVqgL6YDU7CZ+zcVHn+CNQ1a/4n7amoPaq74dcvJIxLHMh6RrPqj8sH
	 5gjs7ixeDL2mnu70bK4lDv2LuseNTk4mTKn3djw4NmZMXZ8o7tBmNwbp57wcCzFSN9Kek
	 nkeLQqOX9w5OOMs6C9ogtzfUDRcdeaUkg5olNrpgwOko3G9N+6bLi7dDyPc03wgWeVKiy
	 CjYPQJmq+2Ia/pN2zXY735bmXGdh2DVOyGdgJl+RaAZuGc0M2PbZzp3c6B+0FsF/KkDOF
	 3lvryryqQe6wIAq4DA0cwsOdfyE3B3tLDBG00S0b0EEznzJOKLSGwh6mpD/x3L03ddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
	b=VBXEgcsfEi0PdpDB2W0d4Ub9V2ZmUYZUoiGFmL+AGf44QmduHc+bQe2K/J2WAYYBWID0
	 rF1eRCxh00DMjxEEpBXrCLPeagKi8JF4aSc+YqlDSo7n8qvAp8w6R4c3Ip2o4Zb9LmGEw
	 IwVPLPCCQGbOtRu3QbW6WYsWWKJTx70fArMpj+9cf5i2Sm1NyVwb6FPnjoJdiXp1OBJaJ
	 pyHdtgbkSV9o5V7xCrQbBSR1rt6hNg7lRJNORMSnGvV8vKDSSlemr4q20wCeavJHxOSqe
	 zN4m2H3BnE7z6v65J03BEHbBSo19xLxu8TVz4Q9yC4hmQuAt/PfTzKm1en1H9+WqAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E7E606A320
	for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 16:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E7E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1607607f8f.0
        for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 08:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217344; x=1798822144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=Hs5qofF+vhGhrOXJeCTS7d+akUpnT0OL3Tmx7xhIvHWRx737wTqaBX1oKALWA0EbrN
         UgArkwKh/1YRxynXZeKCL27+Wmh0L3bjnfY4EDQPNAJs2y+ZYrogbsc/tZ/O/0l6Ng0S
         A3j9NP6wCfhS+uzu3Qdm0IC6POgLSMLS2OCp4LO2V6iChUW85Vk/+hzYzYpdqcFniaBF
         Jp1TfcsTbJGWWfSxyOr6/FKfEgpvHYjMvOugF9nufq+YXZ0f5vp83aNYHzpAUPBVypUE
         3NQzmf24w0IUdMurZb8CTdM1lzELpFCKEG0vBn/apHc5WHtOQoAgYw/43N+VOr3/sZ2i
         s1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217344; x=1798822144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=WHtpEToHlUUuFH2uiv/Efo4ausy6XGd6GARM4bEMpHZvbW7GjO6At2Ecn3oxDgvysu
         cEi0L/4sR7ZavYyKkXIV6MWdIgZ6yF2aazYE2Olwg7WnNxu9OErSGfUD5Z3dBkKRgiR7
         XGp5Lgey7OdfMgshpam5sXxHbEzw7gELQRRemsLs8vUFBWLpfqrImbxXgwNfRsvKWt5i
         MnNs3CoaJO6WtiuW+l9POXZcJIl9+xUvTq5rAZ4SXSRIJ6CM28+MPxfD/mgcqkK+LpWw
         CUfKuG0kNobLCqtEkRteBxxjmK1inSQLy5eJN/hXP8wwTg4Klef0QohuaqFW05LFB23E
         h37g==
X-Forwarded-Encrypted: i=1; AL+hErEN9YZCNrRtNOPQEwlCm/65/JcFr30NakIZHj87B5CS71OQd+lNsU3DzNV+Q/Cz2aIIEPPRzeIZDNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcFeAahwsU3OudKFvhBg/2tQGIt25fa7J6kj7nSSiPk/E2FSLA
	ioydU+OKuZqot79yIYJpwlDQ3oDkLUnbuu13kYzP5snb87JaiA4o7ETu
X-Gm-Gg: AZFdTZfRFXAiZPv57cSzqFJQXJK4fQYPBBNK3p52nw8bVK8uwtNC1DxdB9J6ZwhSRrC
	IA/xotK8ggJoNssSiwbuzLl8YhWs/QPcr8hFdeXkCnaiBbL1iHBCPhWf4jY+r9FIs3ERF/4nRKc
	KRt3WDsDWXHBUsbG5pPWIlDZfHGtet4eywN3f9zFTUOlUm55Je30ecrXOTv28jfZo6hyz3ksqhh
	DqSQrw+pZxR6rxi5y6Sa2n4pYttcLEOfpR//+WOqhPtibJXGXUDAmgumiV0XFSvX0V1CWl/VJeH
	BuD2l6UO6RV4yr6gDNmqeSIU7jSAra+9P+gSXp/BrZvHFV7uN9LRpD6nPQSNj10O8puQDq2GJtN
	Drx2TQOQxwsyyYxmyPvppHBF1AdYETuF7/lXs5S0k1ejYFFI3yH7PODIg+3EXl1Nbl3E5UP7uAf
	BiEnwYz9FiwUaeTgfIrqxkQNc+pIeauzUgoa3KPB3wSwvSzg8hebHJYx1Ukls5p+Tf1gp00xdsb
	Jz1HXgw+nv7Ef/V5YcI7Q+puJvib2nIUA2DE4FEj6jeGi6PP3Wo49WFDMHftRwtkmrAJb3itd97
	FQrqYv2oKBEVqKP17TBYjvFZsoDxcRW+7t+jbjNeuLuR8mrxoPx0k8nEOFBpIDwcTR/67Q1yBzF
	9Wtoj7cpGpDeqwCc=
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25e2 with SMTP id ffacd0b85a97d-4f1492d286amr15250763f8f.12.1798217344138;
        Fri, 25 Dec 2026 08:49:04 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm22874997f8f.7.2026.12.25.08.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:03 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: srinivas.pandruvada@linux.intel.com
Cc: jic23@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Fri, 25 Dec 2026 17:48:30 +0100
Message-ID: <20261225164830.45959-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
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

On Fri, 25 Dec 2026 05:53:01 -0800, Srinivas Pandruvada wrote:
> Better to add
> include <linux/bits.h>

Will do in v2.

> The return error value can be consistent in both cases (-EINVAL)
> instead of -1 and -EINVAL.

Totally agree. The -1 comes from hid_set_field(), which returns it for
all its errors, so I would rather change it to return -EINVAL there, in
a separate patch, than convert the value in the sensor hub. What do you
think?

Thanks for the review,
Ignacio
