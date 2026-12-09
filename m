Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809607;
	b=dhSwMQ8SXSK0/In5oq0A8tn/B2IiuA1EX8XcjGZvTkQFs5wwAOmRZz8Asat2QisjsGGm
	 gUZah3b6ZQReo7bp8aPbS+YYtMk4P9YD4Wi+Wk5YHEIL1ENoDkaE8fCj8L5AhsplA9NVk
	 NWPA45H8L03SWGi37wISRejIpw1us8kkpJXcvZeh7aJ3AxtVfPKk+JOX4XqBtVZmQ1zFY
	 DtnrZHnkyqyVKuBkkTkUfqOXcNROEMr+WHEasO9WQOjRn0q7A8kpNe+3BxLfoI621HiR+
	 1Jr2qVBuOty+Fk9rdkbFfKIXCKZLsppqv5so6iAanHYJf6VXc80dc769SUlaJ9FtjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
	b=NDwq1FYw0iBWbbDImMNROrnh2wiaEbwoZeqr0hyUdOwbROJ3fFW0QAyar2fnOtRg1eNI
	 FmTdKfNtNPeGTZ7H8oG494PfRXcUDCCNi8JrfUvv153fgQb03B0KaVhZuvwehm8J5uNYE
	 h5QfgZWLtp8BpXCcyrkV2zrHuBA5JOj5pQmo637NZrgkLL62d/gdk11Sws+jIZBeBue56
	 CRaQQnQYiDz3TgLYfX4GY2TYdKPWSRS8PIYXq5RGesqUWAWkTBkcmABl692+0JyFWvs0l
	 InQAqCbv+z4d5VulrS0Vc3YLi+rkSyySVOkUTMgQ66xYztJCP5ijEqhndTgrx7iu9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8bR+njk;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC593606A335
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 09:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC593606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8bR+njk
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so1135795eec.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 01:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809605; x=1797414405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
        b=s8bR+njkzAPMCuoUk8Z2Hl9me5WIPNyZPhRA2oyqVDq81NHbfe+X1DMN2/eepkBOl0
         x0AZhdElVHpF1d23V5ox9cJFvCZcwRDbpXNpwA24VJX2Qg1k3hO4M9V+HxxhfDxdXh83
         fo58IRupiX1VpqD7+3chIFvhn6EuVYuwFkB5GAbqikTUU9M5zB7Tgq0SDxZdXTjsiaqT
         LO4IMU9Qjg19xZUudvsx8+hvc48plY3dBNVfimFpw0a9Ju1kLDdLJOvLzEhyDm2q4C7j
         JIcuLqiPnH70t9tO+zoxVx9GRd2YW4RyoqQ+eqNJV/3Faj8IO1IKE46jNQFPSZhF1S1a
         XnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809605; x=1797414405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjZtqqnph3ZPqHNQ6KAi/OWXQzOxkf2aA3ahAq3e3eA=;
        b=YpD4Wgcy0rT53RWBNEsgzz892wO9C3yXkhJj92xgTaZRyAMhSFw+xccQFDVwQBLUPx
         Hi0fbJLl109OxjgJUc9kGZKAoM8ZhO0xlFBFDSw95N6+b6qbQp+aaC8FpiDanAX5MqdV
         rGBxNFpJ7ZpWdVAXwgiCla0QdUvNVCooNgP6y3jiAWvJFAyRu9r9TjhybIh+vg5Ny1F/
         mOIX//VmR4cDayPCysuVuvNXEGI2ECU0seQp/zCFRnkiDx7VbAvJzGVT+Pcyb+Hnbqao
         c9lt6joJXLAI/hxa0o/C1mGtksRFk0B96t9WM7KA4FjTzQ69JJBzvG+z70xlKFFBRKaf
         Nz8w==
X-Forwarded-Encrypted: i=1; AL+hErE4JzbIJzlLnia4iTHtBXJGm5vmkGLFcXF0Myp16TaGpiURy9DUF2CO8h420vX1fnoa4WCM/Xe4BkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFB4n5k3+lGTzjF4lW5yTG9d1oCnr24Oz7k6NRCQZWZcDoIAxA
	dbs1DUqE8k3gKFqIvkxAshtIfQzoDCumLrqaXUWzc3cPipHMSRv5fxnp
X-Gm-Gg: AZFdTZeMCxkfZJRllO3JWQ0Yfy0djMljm6biTRYKcK1AeadfQ/nbg9otB2zVsI0mOCt
	+XK6OgeqeQenhrs9fxNLN5/bC+oTFhHBlFN3vTbhTFIjyhnq3iqAQsi1OAyzRJ5s0Ak3Dq8Jmhh
	IMSSU4B1NRRWemiZuxC7bAd77K04OYj6bWYieZmrl8sVeQ6B486XZcY8EqCmZ7e4lGf3cAhtnSH
	9lFu8bOgfsGRBmPRk3/1uq+g0G8sudn7fXJjPC5b7BKcyX1OmKce/euepTdspxYCIZABI9sFQd1
	We4jhTu1JBPN5x0FXyxz6CGqns9zhBlJxx8ncDNKF5qCk9j0ocjdxnwf/n/q5stIs182xd1zQ/W
	TehbqNozYO6cIhfpX2u30M6MdRJdUobOScK2AQAouvrgFxuoA8C/JQYCZBodNk5MpRqamC2LaYK
	e3pPnatLUcg7EvBdBjY1lhsEAQBSRpN3BGNu77V64iJz1so4TSxnqGvPGIoAdKREZ+Lm5Sh2MPf
	R/FN62/ljHXNWnPKaXP3pQ3moIZS3fPEX/Qkd540l58aHKbwXU+1CUUMitheC7hVR27t7+lKS9n
	PalxfuC/qO1wotVxHvOL5E0OztaGi7nkYHdYqlgYIb3aTP3gJlRK9PCiW49FfOfa6WvwqP0BBki
	4fAvFItrnS1VSqnINVUgz6ad2NSWL6OZCVRokmtlfD1dTEgDCYfh6NBhAs7lU9lIAzVijx4jj3z
	cafdW5o3CLLCIKiWqiYYS5LcO1SChsR5pHhWAiO9nbWw==
X-Received: by 2002:a05:7301:2926:b0:387:435c:c223 with SMTP id 5a478bee46e88-389bc3df88cmr3016410eec.32.1796809604724;
        Wed, 09 Dec 2026 01:46:44 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:44 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 0/2] iio: proximity: sx93xx: use int arrays for the sampling frequency tables
Date: Wed,  9 Dec 2026 15:15:34 +0530
Message-ID: <20261209094636.7679-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sx9310 and sx9324 still keep their sampling frequency tables as arrays
of struct { int val; int val2; } and cast them to int * for
read_avail(). Convert both to int[2] arrays, as was done for sx9360 in
ca86ac56df73 (Andy's suggestion).

No functional change: for both drivers the .text and .rodata of the
object file are byte-identical before and after (x86_64, W=1).

Arnav Kapoor (2):
  iio: proximity: sx9310: use an int array for the sampling frequency
    table
  iio: proximity: sx9324: use an int array for the sampling frequency
    table

 drivers/iio/proximity/sx9310.c | 15 ++++++---------
 drivers/iio/proximity/sx9324.c | 15 ++++++---------
 2 files changed, 12 insertions(+), 18 deletions(-)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

