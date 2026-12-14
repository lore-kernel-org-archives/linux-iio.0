Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231685;
	b=RzbDMISlSBl588a+RgOPNcYR+8I2RYlw2BiezHhRJ0U5+SEZdBNg0qWpnwWpY/ewspp8
	 4sCiwrhtQvG4oTQJVZYvpcJGzyNMJs/CDKymmabrtkUF5AKdhwGfq4czV203lc1PXHQPm
	 db4Lia30eVvWbmHYq9siam4OfOcpZ0moVvSVBuF6PAZLZG+6sFE8jYLcGJUGnaLyQ7hEK
	 c0rxAPeRQlhPQbd8/0wAmWA88MVttaS9tri9t+rFkX7350sPyo5nijC+YdMJ6bGgPt8wA
	 vneQ2iF2/+uRHUE95APc+pgDFoFaHGC5ObaYIH5dRSrKCQDTo2UF5J+zxMy6RuY3xRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
	b=srpl4TT6CWeBBCZMbUzr/k+fn4ab8ke3FfKX3hVtQaLt/ON44Bt9Y7oyvjOu1DD9uKVr
	 kZKzH7kmmEXq/uMKlDa1L0va58k5ofKimOuKOD2mqii0SpGe2CGDw2jO2yiPj8MiRj4Zh
	 Ch201uz3OdxogEYGkAT1K16MXcaFy0UK4/HkpfZ66evCPd5hZHRdQQU1TIaVAGb8REiwA
	 UT3LTbQE4Qmh3FNKgVlgfQnN1rbk1svCKDoU7Rg2EUkN8t5Bnx/G5hix4i5F53ncp8Rtp
	 AxM/abvhdzpSCQ/cBLKx/iD1XP6afA0PIm8tqJMPHurXiZgoxbqyxLuIsmwxkDyDjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6AB606A32F
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC6AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1808846e87.1
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231683; x=1797836483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=yRbS26avSM3da2U7GM7seZACs9KKROvYagNp7tW5vgtDSN9JhoifzEtUG8RgXO9XdX
         YBUYqPzNe0NJvjsWi7xUAuYlxr9QGFIETB+TpAjFS5qLF6QJ8BUZJssyZAtVphhFPvhB
         pgHLGmG77lUJvMmh3i5VnRq7Wc2XkK8Zr7wPnZjzG20UKpXPedOSjSPQ1nm7KjV3w4jh
         XC19+MsqqE8MBgLTXMMVwLjFkdTYLB7AGNi2gmRnHYokqKEc6H4FaakEczY2AcikY1Wp
         6bIEitvqZXpU7OWD3z+81Xb1oXSQlL6xl4I2EwcsqUh9xx1YdkFaIITFMkwOmX2zPdtq
         CZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231683; x=1797836483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=FIEJfZdVQrUvMJYn/YHe7LlA/QOy0cYPLycET0rLUXllbFN9Yu9CthF1Rdl1SKbb3c
         oUdVakH0P9L0BAVh51RPDVppF6eZMAzVVzBmK++URiTijbx+jDj8CL1p4te2eeTb1GIR
         AIrsEomLKWNLmlzXBtFs6og3rHy++3nm7F4f5sgRxugASePMveO+W+2feA9k+G1kLade
         94mAJa8CBRA5v1FrX+I0RcE2aZO9djgoBWQ/KEIApjLi+qn/L+DMYQ8cjmBjpFs8hZ/a
         e8zVYLa54okRMOm7X8bGeHW95i/cE1Wk+jKkegTc2xHorNZ2x2XR2c1oYrKT5F/2+XAl
         rhKA==
X-Forwarded-Encrypted: i=1; AL+hErHK4Ov7vVS/15qH9sBYeZbbCV9M8lBs+tR1ZXGkqMMn7PDQUrJlNcbPVzL9II17ofU4d8sOMrSYvb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq/bkmptezqqU2EUWEr73CgAXh2IY/Vht25v7vlkq+3N5rQJne
	bOHp3mwhbGdRMiJskKsHfRoziLvl9l+RHxKEWHjRk/Fq6DdD7Gc7Cz3Y
X-Gm-Gg: AZFdTZeP9adb3nOtos9iIb6DWqO/8HhUpxscbvDmpQAX6k/GZBCS8lKD8JvX3GY3t4b
	LEwaK/KQS0m1ki6/9BmxWrZNN5yo9FX5zmjHYR6899y4ajmR3jBZ8dHs4oc4OXqhjaNaNk4bXlu
	elrSTIhRZnzHlls6DAJlYK/vlZEqTeq5VDGa62KfyU+o3UYzQbpT8Qcv1/y6To1GqpwTg4GU/ve
	Kfdw1ASiCkFq1KmHKZmIgnubgIgcPKQ06nabbD2maerV8rrmh8YBfHiWxKKyy5fYN0BdVRTeo6z
	2D2Dhl86hJqBwAUxkDBSAr13NywptAqlnYEMwcEPF1CRSi4F4xL07nPyP4J+jQkZEUGfz9bWasf
	Bu5F5K80RkHVBSa2TfqSdwl6fHG9rm+WVKJdzBjNVqT4YaBMkANUGVDiPo22jfAIvNJekAv7Ghw
	vcyS1nQ1DGfK8p9Fy/+nDhFxYNUG/xR10P/s75YgrFuOb379X+p1Ox1J6DqWGL9CoOIviA30P7E
	hIoS4JNHnDYDYJVwji8MSFG/DmaroAL1IxhuJXGFvYwkTVjSjtRgdo5bJGLLiMFPQYupiUwk+jm
	SRLw5+UYXyafYdlhEcf0iPvFkjusiOLasS5hGTK0K5cUEDgyEtquJHq6ujhWP8WglA==
X-Received: by 2002:ac2:568c:0:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c516081528mr1346951e87.14.1797231682639;
        Sun, 13 Dec 2026 23:01:22 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm8309179f8f.51.2026.12.13.23.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:19 +0300
Message-ID: <20261214070119.1263046-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213234732.41342c2a@jic23-hlaptop>
References: <20261213234732.41342c2a@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:47:32 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> I'm curious, why no support for control of the thresholds?

No strong reason beyond keeping the first version minimal. The threshold
and the two hysteresis values are read once at probe from the vendor
setup table (B_PROXCTL3..8) and exposed read-only through
read_event_value(), so userspace can at least see the trip points.

They are writable registers and in the same scale as in_proximity0_raw
(both are the 16-bit CDC value), so adding write_event_value() to set
the rising threshold and the hysteresis is straightforward. I held off
only because there's no datasheet, so I can't state a validated range to
clamp to. If unclamped is acceptable (userspace can already write
nonsense to plenty of event-value knobs), I'll add write support in v6.

Thanks,
Adil
