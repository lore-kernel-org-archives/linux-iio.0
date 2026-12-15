Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=Hr3mR+lzzOEkAQne+az7BtV0N68g9iSLid74xmwTTXrNFf2r7N0pJ+I+Gwgk+wywsbc3
	 F8MPV+FavqOUXsYgHc+s2Jqah19n1TukNEvRq/6NCpwFICWfw+0Vkwg0VTgaMEqWL+C7F
	 fgFvPfg87QB0ATEDVcpRybyLoMummCtpfM9l8/RqFaOgqYLWfwfG50H1ZIuGWBHV9oR2g
	 X0DynfkPoE/CVWhl89MVAx+2gcAM6qw7F3lI2AmOTBX9ub3AeyNr1dOGDlF72BX89s0MA
	 wjw2bgQa2V3j7z7MJndIaoY7ftvmGV4Tbi0ywEjfTHDKt2jNn5zvHvEjIcdbUZ3JYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
	b=odYHyLJoWCT9xc8eysfm6ALWCQDIzmk2ClG8SiWjf3KNuD4bEWJyEYR6LWaEcVVsqYSf
	 slHwK179Vt6YWWTtCO2gbqqQI7ke9BpjrdE8JXPLs2IeeJpXiIA4LPXuB1ZHWsNYfK50w
	 slmeYQ3TnMkM0Z4D3UVdKWbEh6e8j20+9rmv5sFCLu1C6B7dAyJR+N+fnFA0oq+2ZZsmY
	 zTPkyffTBfRMmf3Y2rsuJzY5PkrlcxfVQSaNAC6SGPUihx98OF5PWQyq1zgQbLlji4RR9
	 9Bt091esY9n32up2ckZIuEPXAMRkQGI6DYe4czEaenciCtjDv9rRZ3lD608nWcS80dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UFjgkgXR;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451FF606A326
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 12:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451FF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UFjgkgXR
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so544377f8f.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 04:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337792; x=1797942592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
        b=UFjgkgXReyYkxsshWfa4InERZYUxHso/WycUbGoUbzKV0lzG7UzeEteizySINQ078l
         cUyuVlNqx+vaLGOZcwdVmkUdnFCHRMjnw3AgxSrnLj6GoF71GtHwzE81ZLyyvOkMytfE
         c7IGEM2OmUP1gcE1aDH8Qa+zqW9k3qu/NdfZ8mvLhjiIf8pwnJGX0/4Yz0X9IF9BcWPs
         TYsTWX5ek0x1X3dceP0KXlXcZI2ecnLs55HY+krtgbv3wK8AtaUa/iJskPUoHKE0odt6
         7b8OEhZ727Bc5qZ1W4u4Zarq63upQJP/fgU2DVbd0+aQaCz5NNXPmhZY0zWRvn98LRuD
         7dAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337792; x=1797942592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqB7/U/pEBtWNrcz1/fNiYA+VHeGAXiXLVQq9GW7R54=;
        b=DLHOHWApPjE0AdP2JOWEkifdPdDT08LayfHNdNz+bac0b7n3YMBcOclaRNhMOyzJu9
         nO4uSqjVIISREpP9mPIpLARBxAStWKioyNymSke0r6ddmJN6NpdqGNKwMaZnrRjevC5T
         JN2MpsZf0g3g0X18JcW2sNHAYiUQN8C1B5TJ183Uh/fg8lUCGBgFmj/s1gKhY9aibCFd
         83hPF8Pwf0GV/D4SdalwsiFfuWIC6XUrx7nxm1va/w0xTt5ysGnUbGO4F7mRAWAurtKP
         Eb76kTLS9rCqZSEn2ZFmF/nZdH59XdWXpqn+qQnyXf/sKZkNhukd3KYhzy1MLA0WX0m6
         horA==
X-Forwarded-Encrypted: i=1; AL+hErFGk7GyE/7qKmT5KrI9jiUePRvAFjnK1nKFJ+lI+3dKcuEKjrOCoPwsISzTF8mS7scwxukYG/U6KMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsJ+K43v5g7KpbPpCHD6+leYY68nXuoVZpHkkb/G3iFTd7nHiw
	JMpVf3xr02gzwWPhh0wrfZGReOpWBmGbhKLvTw28R2fQiuB/0Dn2js9OoJGzD01BIlY=
X-Gm-Gg: AZFdTZee9VJzRN/rC7nVq9NboK8zbhUJep6mzhqNJmk8G8hOabyhd1pyymR3Q4MHZd8
	3UK+2WNlIDqnUz+BXUZ/bXYauaxM7xI2g8jFzKe8qgoIfpl9RqhBPZyHmCRYHQQrYSmWU5xU+I3
	uV7pcpvIMvnzmnNwdIQzifoRHhHc4b1p9Q7pg3Id+7HhkWERwJb56v0RTgkWrymicT1+qsS3iax
	FHh9belW70eZ2GbXDtth7pA1+gwVm2NRpMHWC0fJDWmZDq/Tjc094AMu15UGa+nDLp7rIUb7ANf
	wU+fCCH1aHEzPCEdP/O/UVkm5w3RwVn2XSJLR+ZB7OE8SJjp5N7S1hDptnNxPeaOqU/9urcs/mt
	paO6QV6xxKbXSoqimo7mJJopueDa3OoMVE2coagGJFN4/iwS5BN9CuHVCu/JK3vKJ+0fG+x0yp7
	WFH9vM/W+bG0GAhrMD7Rj1w2g3hWElLKt7mTyqi3RlmLxlBjG0HMtyfaFYsYgQ+XsTvrWnd4xgW
	5kck1rckCSzWVtB2nY0dagiCSmgOQHzj0qJ7hWiUK7oXTm6CbcKWpK6JuCryz7JamcwsKT5AKcI
	pwQatx1kB0znIE5TzZnt7FU6bXd1qUoIOa0OBEYg/cL312LXriO+w5rCyj7SBOJtDYTKJ9Wrz6u
	Rjaq4sz8gtylhrraOH3rrVN7BmxqNC5k=
X-Received: by 2002:a05:6000:420d:b0:4e2:9ee6:1124 with SMTP id ffacd0b85a97d-4e5572ea5a3mr18504591f8f.2.1797337791613;
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iio: magnetometer: fsl,mag3110: Add mount-matrix
Date: Tue, 15 Dec 2026 13:29:47 +0100
Message-ID: <20261215122948.81882-2-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215122948.81882-1-gerard@teslabs.com>
References: <20261215122948.81882-1-gerard@teslabs.com>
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

The MAG3110 measures the field along its own axes, and boards may mount
it rotated with respect to the device it is in, so its axes need mapping
to the device frame. Allow the optional mount-matrix property, as other
magnetometer bindings do.

This binding is also used by PebbleOS, which is where the need came
from.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 .../devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml      | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml b/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
index fbe8c2eb0857..92559b974e3e 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/fsl,mag3110.yaml
@@ -23,6 +23,9 @@ properties:
 
   vddio-supply: true
 
+  mount-matrix:
+    description: An optional 3x3 mounting rotation matrix.
+
 additionalProperties: false
 
 required:
-- 
2.45.2

