Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944990;
	b=OiY0ePoiRBc8ezYGSEN3kQi0JqEQMJ+T7pmuAqF/A1h9BfbRQYDK2jkM20rcqptB2h/M
	 IjJ5bIc4zNqXg6GqZ689ATI9/SHKirso4cfCvkJ1Cmnca4sxCd9/37LXpg+MK/G91hjFM
	 7+kOeiSYGwnaNDaoiPlloRS10DtiwxgriEz2vKZOjHZ/srJHf4WonvM88Av8OAiXgKj+b
	 DCivHAF8zWjIwoOqMFAZBrfEKYM1iey2xtOYPT7/f4USui+urGQIjf/bu8XF7HuFyqpte
	 KVwmk6WYCC/tyeMPQuPPltz3U4CMVWMMXjVpPv13hZ9G85j8NCKC8DETp2kmkJvtARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G0nFuR+qjCHCNorgHyacRjwCDF/HQw4GgLu0up1/hnY=;
	b=d4dymfqec9gcJ6kzhLxXs3PiS0Bg8sMOe9fheRMDUT0vbDnqBumBwXKntIHbXfj6PQPt
	 eJTuxxmh+PEJIkCcDuvk21bgv22hC+W1gx6Oco7TUgKlnEfw5i9j5n5D6bYQwBa/yL/Uf
	 1RJZYMcCDL77kZt+4OEYVLTuE1UQvoskAL/Wr2+RWVKs0PrNGZk7yoxHw4ZsOBFqwIDUe
	 Gzw6bWgjso1ZSN2oM+qqsLUPD7QJMoAL5Lv4lV/3aisvTqpgqt3XsfcH+JdU64sWISYo3
	 fSt/DA0CYJpCGpuSeMQ8+CaDer6hFJzxCYR3Ka+km1/M+8dt4myfARADSv7Y1E3TyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5yfpyUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA66606A31A;
	Thu, 10 Dec 2026 23:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5yfpyUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B861B1F00936;
	Thu, 10 Dec 2026 23:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944990;
	bh=G0nFuR+qjCHCNorgHyacRjwCDF/HQw4GgLu0up1/hnY=;
	h=From:To:Cc:Subject:Date;
	b=N5yfpyUwoUt2uAuIjZy+su/TnEeqFKbwlIqwUHXa/DTUV+YmPWM50k2tYcX7HXNdc
	 J1hzeCT1gAuPg6XqVYy5+Zg1L3RP0f/S3PjIy3go7W7MEw9w537JK1VUNK8oRHfvpg
	 OA/G03YoW/eEMxjp6bvgTd8iMX0BKx1YFU3wBcAr1BfNz/QabkwZvqknFsse9EiWO1
	 DivM0XlBtmvlx1d6+6f0l7YZkqT/08Ze43hxh3ofNDnF+ell39QUO2ZLNpP4uCA/ZG
	 3Y07NeQPmOtORSrM4KQTI1EWA++PaOuxDhYyHl/FYrRFUJbaIz0Cc8EKw2/FVLMEL5
	 gVF51QqTbSSGA==
From: Bjorn Helgaas <helgaas@kernel.org>
To: linux-pci@vger.kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Hans Zhang <18255117159@163.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH v1 0/3] PCI: Replace whitelist/blacklist
Date: Thu, 10 Dec 2026 17:22:53 -0600
Message-ID: <20261210232256.2020426-1-bhelgaas@google.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Rename whitelist -> allowlist, blacklist -> denylist.

Bjorn Helgaas (3):
  PCI/P2PDMA: Rename whitelist -> allowlist, blacklist -> denylist
  PCI: Rename whitelist -> allowlist, blacklist -> denylist
  PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()

 drivers/pci/controller/vmd.c |  2 +-
 drivers/pci/p2pdma.c         | 50 ++++++++++++++++++------------------
 drivers/pci/pci-pf-stub.c    | 10 ++++----
 drivers/pci/pci.c            |  4 +--
 drivers/pci/pcie/aspm.c      | 22 ++++++++--------
 drivers/pci/vpd.c            | 30 +++++++++++-----------
 6 files changed, 59 insertions(+), 59 deletions(-)


base-commit: ddf4e7a4d89b7fcc23fd2dc59131799bc614b4a9
-- 
2.53.0

