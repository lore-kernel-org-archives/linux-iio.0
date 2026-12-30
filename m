Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.45.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637919;
	b=3xf1/AA9JYvuZmwLsiOE8Cn8jApKIpzYfysPlCv5dIsLeKQHWMZwPy4huPQTEJ016ATB
	 GZqA0NqEc0cc33ye9YVM92a7fhB3ATBdXMS+D8O3saOog2eSYs+PiGbSvq3ZuhXuup6we
	 v950vtLC+kbvjNgoJIFlsMVNNpDJIjhTl9ZjT1ppRXbKbBEhu72B9qLjuPnWWBvqfuNxA
	 IZ5ddlg8faK7LWLriquD6i0znZ3OvXkdBVOnDC01Kau+gHggNmt9fux7prv0WFcu0Dg4E
	 i/VYsbZp8v97tWmEsF2CZGlaIZkbAUbFTxAVYDlvI27UhuUC4wUWBru7IeTj3yMGDSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637919;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=/1wdNTqCGL4v/sJ6+D+5Pmojx25/jBt2rHvtsHv+i+k=;
	b=TsEv8UR8HG7DpG4XbGjEEHPaajpGbNW0tByaYJkQ8iWnI3/8Sl/8y/4G/B1Ws/gLvm7k
	 sHazJAAKx+6YZQ9uj3Y3mmfum9SC34gAUaF47X7vTvuv01RcpqM0hSi2mmmLsTMFkFtfd
	 M/a0p6BWleD3wrgBahRqw40+AoirxJ6FH5ZC4ID648SCOwd29Z+dENEV2cmbdRgzYfNFs
	 ZrhUkKlcCMsvBIeoRFTrXtmz/TMADWy6WIxCeY2EJnHVAzbJYNsNfgD/ScvEwdgGJMaZD
	 Zom4x5RQjM6wgpyxHdyhqsE7TKnd68L4P09og6vR44oTJBVvCZ8+W0joR3qomuKO1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.45.168
Received: from 20.mo550.mail-out.ovh.net (20.mo550.mail-out.ovh.net [188.165.45.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F55606A685
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F55606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.43.44])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jzrkZ6Qltz5wFp
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:38:30 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-c7prl (unknown [10.110.168.82])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 50505C2A03;
	Wed, 30 Dec 2026 13:38:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-c7prl with ESMTPSA
	id rOGrCFYJNWswEgMAryvmLw
	(envelope-from <ardox@axos-project.com>); Wed, 30 Dec 2026 13:38:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003ce453a92-0ef4-476d-bd29-f7f952af4351,
                    E03DE417A2298C30D69F14E6336AC09E6FAAE612) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Wed, 30 Dec 2026 14:38:36 +0100
Message-ID: <20261230133840.35156-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 672725197384706794
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEvnhQSIU+E5iSYOUMlBHPNy8Qt1e8oDnOMJOrjawhMNcSqxCEhfieEjKDDQQUnUK/MuWGI2xqpr+jarcHaEIb/bjjmJ+If1EjbKSmbKqv2GefvupEnVH20kmIAujdDZHfZeWqh7u+hD2ORfyYbi2tg7PZukeLOHIDwog/xPqvYkc1QOs0Tj7nPeYVH+KP6KU5WmxOuQ5DjhNzKg72FB+u2BMm9HDuOMmCFhQuKxwRwm5j9Tx7uJ86XHXXwFPXVG7eHvHfqTS2vCUJ5BkKBSAtdfLEGqH5TTPDmA7MyUi7wOtLZX6SQn2tciyPvLpxbeJ1NY38CfTxlK0LLe6Nb/09vaVlmkcPCRdGNZqoUp2Z3IcWs8kZTvumNjxh3AQuh/qC4ivFeIOwkWIzloXcF1uqZyWxlxKPr04viRfSkWhLGjFZQ0Wy5fvfK1SLJFTna0Ioe1LhMKSYapdahO5KSR6C+aRN+2YzWudOLeQROa9QibpDNwBDHCfGCu39I0fzGw8gEkd8MC1m7zi60XLH1q/061a11Mb4L96YmOj/qStvDLqtFg/Y8zd0siGDuPnCSg5yJ8sSZbXO5pfBblTL6bIjrTy0sGBUtwyyDVPGY0RQd0PtY8eqeeLIOQ4BTOnzBbz/maVY7LfafqJZqL8xQkjCEw0ZWDbwOutchmTYv12a5Lg
DKIM-Signature: a=rsa-sha256; bh=/1wdNTqCGL4v/sJ6+D+5Pmojx25/jBt2rHvtsHv+i+k=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798637911; v=1;
 b=I/KEn7ibnSFYHKwYbS9u646Ia3h+3WuebctLBONUfJhWE0nsirr6RZbxHyTAc6xn3mSQunr8
 B6UZ9rNCrWix4yQ3OlqJxktSSaAteEKbEqG8UmpbEg6KgmYaHTEfrk0i5gtuQcSxoQZKqAXc246
 hPzlTwkXUX3f0Vh7i08ouw8B2alP/C4YF6/o/ACj5MmBrLqrifwi+bOiOHhBzbg+KJ5qHFLZjog
 KzyjrIYC69+N+7IkozxOzmJ1BTocmv34VQFApAeCbxAlHGe75Lj9QObqJ4sFSMfA75mi9du1Dl+
 oE4gS+9JbnvogUMnxssvN0JQQneSpo+heBKazItqxFtSw==

This series enables out-of-the-box Human Presence Detection (HPD) on
laptops equipped with the Shinetech ASUS FHD webcam sensor hub
(3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
general issues in hid-sensor-hub and hid-sensor-prox uncovered during
bring-up:

1. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
2. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
3. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
4. Initialize a default low presence threshold (1200 mm) on probe and
   system resume when firmware leaves it at 0.

Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
distance readings via /sys/bus/iio/devices/iio:device* across cold boots
and s2idle suspend/resume cycles.

Changes in v3:
- Patch 3: Clamp out-of-range NullState readings to attr->logical_maximum
  for HID_USAGE_SENSOR_HUMAN_PROXIMITY (keeping 0 for HUMAN_PRESENCE and
  HUMAN_ATTENTION) in both prox_read_raw() and prox_capture_sample(), and
  update the commit message accordingly.
- Patch 4: Use pm_runtime_force_suspend() and pm_runtime_force_resume()
  for the system sleep PM callbacks to avoid redundant suspend/resume on
  already runtime-suspended devices (keeping the runtime PM callbacks
  separate since pm_runtime_force_*() are system-sleep helpers).

Changes in v2:
- Drop the pending buffer locking patch (already addressed by Lee Jones's
  "HID: sensor-hub: Serialise synchronous read teardown under data->lock").
- Add Fixes tag to the Ordinal 1 / NullState patch and restore block
  comment formatting in hid-sensor-hub.c.
- Clarify in the commit message that out-of-range NullState readings are
  reported as 0 in IIO read_raw and buffers.
- Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns in
  PM callbacks, and express sub-meter unit resolutions in mm in
  hid-sensor-prox.c.
- Use full legal name in From and Signed-off-by.

Adrian Arjoca (4):
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Validate logical bounds and handle
    signedness
  iio: light: hid-sensor-prox: Initialize default low presence threshold

 drivers/hid/hid-sensor-hub.c        | 384 ++++++++++++++++++++++++----
 drivers/iio/light/hid-sensor-prox.c | 287 +++++++++++++++++++--
 2 files changed, 600 insertions(+), 71 deletions(-)

-- 
2.56.1

